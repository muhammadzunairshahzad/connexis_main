import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/models/week_driving_score_model.dart';
import 'package:connexistechnologies/models/week_mileage_fuel_model.dart';
import 'package:connexistechnologies/services/base_service.dart';
import 'package:flutter/cupertino.dart';

import '../utilities/core/helper.dart';
import 'auth_service.dart';

class DashboardService extends BaseService {
  Future<dynamic> latestLocation(String assetId) async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return {};
    }
    dynamic body;
    String customUrl = '${generateUrl('dashboard_latest_location')}/$assetId';

    ResponseModel _responseModel = await this.request("", customUrl: customUrl);

    if (_responseModel.status == 200) {
      body = _responseModel.body;
    }

    return body;
  }

  Future<dynamic> assetStatus(String assetId) async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return {};
    }

    dynamic body;
    String customUrl = '${generateUrl('dashboard_asset_status')}/$assetId';
    ResponseModel _responseModel =
        await this.request("", customUrl: customUrl, loader: false);

    if (_responseModel.status == 200) {
      body = _responseModel.body;
    }

    return body;
  }

  Future<WeekMileageFuelModel> weeklyMileage(String assetId,
      {String weekNo = '1', loader = false}) async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return WeekMileageFuelModel();
    }

    WeekMileageFuelModel _weeklyMileageModel = WeekMileageFuelModel();
    String customUrl =
        '${generateUrl('dashboard_weekly_mileage')}/$assetId?weekNo=$weekNo';
    ResponseModel _responseModel =
        await this.request("", customUrl: customUrl, loader: loader);
    if (_responseModel.status == 200) {
      _weeklyMileageModel =
          WeekMileageFuelModel.fromDynamicData(_responseModel.body);
    }

    return _weeklyMileageModel;
  }

  Future<WeekMileageFuelModel> weeklyFuelConsumption(String assetId,
      {String weekNo = '1', loader = false}) async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return WeekMileageFuelModel();
    }
    WeekMileageFuelModel _weeklyFuelModel = WeekMileageFuelModel();
    String customUrl =
        '${generateUrl('dashboard_weekly_consumption')}/$assetId?weekNo=$weekNo';
    ResponseModel _responseModel =
        await this.request("", customUrl: customUrl, loader: loader);

    if (_responseModel.status == 200) {
      _weeklyFuelModel =
          WeekMileageFuelModel.fromDynamicData(_responseModel.body);
    }

    return _weeklyFuelModel;
  }

  Future<WeekDrivingScoreModel> weekDrivingScore(String assetId,
      {String weekNo = '1', loader = false}) async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return WeekDrivingScoreModel();
    }
    WeekDrivingScoreModel _weekDrivingScoreModel = WeekDrivingScoreModel();
    String customUrl =
        '${generateUrl('dashboard_weekly_driving_score')}/$assetId?weekNo=$weekNo';
    ResponseModel _responseModel =
        await this.request("", customUrl: customUrl, loader: loader);

    if (_responseModel.status == 200) {
      _weekDrivingScoreModel =
          WeekDrivingScoreModel.fromDynamicData(_responseModel.body);
    }

    return _weekDrivingScoreModel;
  }
}
