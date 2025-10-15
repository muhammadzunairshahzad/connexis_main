import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:connexistechnologies/models/movement_history_model.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/models/tracker_history_model.dart';
import 'package:connexistechnologies/screens/history/history_methods.dart';
import 'package:connexistechnologies/services/base_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

import '../utilities/core/helper.dart';
import 'auth_service.dart';

class HistoryService extends BaseService {
  Future<dynamic> getTrackerHistory(String assetId, int duration,
      {fromDate, toDate, activeTime = false}) async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return [];
    }

    List<MovementHistoryModel> _movementHistoryModel = [];
    TrackerHistoryModel _trackerHistoryModel = TrackerHistoryModel(
      consumption: 0,
      distance: 0,
      avgSpeed: 0,
      maxSpeed: 0,
      alertCounts: 0,
      stopsData: [],
      pools: [],
    );

    if (assetId != '0' && duration != 0) {
      if (duration == HistoryScreenMethods.CustomDuration &&
          (fromDate == null || toDate == null)) {
        return Future.delayed(
            Duration(milliseconds: 1), () => _trackerHistoryModel);
      }

      Map<String, String> body = {
        'vehicle_id': assetId,
        'type': duration.toString(),
        'from': fromDate != null
            ? (activeTime
                ? fromDate.toString()
                : DateFormat('yyyy-MM-dd').format(fromDate).toString())
            : '',
        'to': toDate != null
            ? (activeTime
                ? toDate.toString()
                : DateFormat('yyyy-MM-dd').format(toDate).toString())
            : '',
      };
      print(body);

      this.method = 'post';
      this.data = body;
      ResponseModel _responseModel = await this.request('tracking-history');
      if (_responseModel.status == 200) {
        _trackerHistoryModel = TrackerHistoryModel(
          consumption: _responseModel.body['consumption'].toInt(),
          distance: _responseModel.body['distance'].toInt(),
          avgSpeed: _responseModel.body['avg_speed'],
          maxSpeed: _responseModel.body['max_speed'],
          alertCounts: _responseModel.body['alerts_count'],
          stopsData: _responseModel.body['stops_data'],
          pools: _responseModel.body['pools'],
        );

        for (var data in _responseModel.body['journey_history']) {
          _movementHistoryModel.add(MovementHistoryModel(
            state: data['state'],
            startLat: data['start_lat'],
            startLng: data['start_long'],
            startAddress: data['starting_address'],
            startDateTime: data['start_time'],
            endLat: data['end_lat'],
            endLng: data['end_long'],
            endAddress: data['ended_address'],
            endDateTime: data['end_time'],
          ));
        }
      }
    }

    return {
      'tracker_history': _trackerHistoryModel,
      'movement_history': _movementHistoryModel
    };
  }
}
