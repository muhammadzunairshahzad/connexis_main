import 'package:connexistechnologies/screens/report/distance_report_screen.dart';
import 'package:connexistechnologies/screens/report/gen_fuel_tank_screen.dart';
import 'package:connexistechnologies/screens/report/idle_report_screen.dart';
import 'package:connexistechnologies/screens/report/journey_report_screen.dart';
import 'package:connexistechnologies/screens/report/movement_report_screen.dart';
import 'package:connexistechnologies/screens/report/stop_report_screen.dart';
import 'package:connexistechnologies/screens/report/vehicle_fuel_report_screen.dart';
import 'package:connexistechnologies/services/base_service.dart';
import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:connexistechnologies/values/reports.dart';
import 'package:flutter/material.dart';

class ReportService extends BaseService {
  Future<void> generateReport(
      String assetId, String reportTitle, int reportType,
      {fromDate, fromTime, toDate, toTime}) async {
    print("report $reportTitle");
    if (assetId != '0') {
      String screenToLoad = "";
      String customUrl = "";
      switch (reportTitle) {
        case ReportConstant.genFuelTank:
          // this.requestUrl = this.generateUrl('genFuelTankReport');
          customUrl = "${generateUrl('genFuelTankReport')}";
          screenToLoad = GenFuelTankReportScreen.id;
          break;
        case ReportConstant.journey:
          // this.requestUrl = this.generateUrl('journeyReport');
          customUrl = "${generateUrl('journeyReport')}";
          screenToLoad = JourneyReportScreen.id;
          break;
        case ReportConstant.activity:
          // this.requestUrl = this.generateUrl('movementReport');
          customUrl = "${generateUrl('movementReport')}";
          screenToLoad = MovementReportScreen.id;
          break;
        case ReportConstant.idle:
          // this.requestUrl = this.generateUrl('idleReport');
          customUrl = "${generateUrl('idleReport')}";
          screenToLoad = IdleReportScreen.id;
          break;
        case ReportConstant.stop:
          // this.requestUrl = this.generateUrl('stopReport');
          customUrl = "${generateUrl('stopReport')}";
          screenToLoad = StopReportScreen.id;
          break;
        case ReportConstant.distance:
          // this.requestUrl = this.generateUrl('distanceReport');
          customUrl = "${generateUrl('distanceReport')}";
          screenToLoad = DistanceReportScreen.id;
          break;
        case ReportConstant.vehicleFuelTank:
          // this.requestUrl = this.generateUrl('vehicleFuelTankReport');
          customUrl = "${generateUrl('vehicleFuelTankReport')}";
          screenToLoad = VehicleFuelReportScreen.id;
          break;
      }

      Map<String, String> body = {
        'vehicle_id': assetId,
        'duration': reportType.toString(),
        'report': reportTitle,
        'start_date': fromDate.toString() ?? '',
        'end_date': toDate.toString() ?? '',
      };
      print("Post Body: $body");
      this.method = 'post';
      this.data = body;

      print("----------------body-----------$body");
      var _responseModel = await this.request("", customUrl: customUrl);
      print(
          "------------------------------REPORT MODEl-0------------------------------${_responseModel.body}");
      print(
          "------------------------------REPORT CODE-0------------------------------${_responseModel.status}");
      print(
          "------------------------------REPORT MESSAGE-0------------------------------${_responseModel.message}");
      if (_responseModel.status == 200) {
        Navigator.pushNamed(
          this.context,
          screenToLoad,
          arguments: screenToLoad == JourneyReportScreen.id
              ? {'assetId': assetId, 'reportData': _responseModel.body}
              : _responseModel.body,
        );
      }
    } else {
      print("---------------IN ELSE-----------");
      Helper.showErrorAlert(context,
          title: 'Error',
          content: 'Please select all required fields', onPressed: () {
        Navigator.pop(context);
      });
      return null;
    }
  }
}
