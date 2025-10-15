import 'package:connexistechnologies/models/current_asset_status_model.dart';
import 'package:connexistechnologies/screens/alertNotificationDetail/alert_notification_detail_screen.dart';
import 'package:connexistechnologies/screens/asset/asset_detail_screen.dart';
import 'package:connexistechnologies/screens/asset/asset_list_screen.dart';
import 'package:connexistechnologies/screens/auth/forgot_password_screen.dart';
import 'package:connexistechnologies/screens/auth/login_screen.dart';
import 'package:connexistechnologies/screens/auth/update_password_screen.dart';
import 'package:connexistechnologies/screens/auth/verify_reset_password_code_screen.dart';
import 'package:connexistechnologies/screens/follow/follow_screen.dart';
import 'package:connexistechnologies/screens/fullMap/fullMapScreen.dart';
import 'package:connexistechnologies/screens/history/history_screen.dart';
import 'package:connexistechnologies/screens/home/home_screen.dart';
import 'package:connexistechnologies/screens/map/map_screen.dart';
import 'package:connexistechnologies/screens/notification/notification_screen.dart';
import 'package:connexistechnologies/screens/profile/profile_screen.dart';
import 'package:connexistechnologies/screens/report/distance_report_screen.dart';
import 'package:connexistechnologies/screens/report/gen_fuel_tank_screen.dart';
import 'package:connexistechnologies/screens/report/idle_report_screen.dart';
import 'package:connexistechnologies/screens/report/journey_report_screen.dart';
import 'package:connexistechnologies/screens/report/movement_report_screen.dart';
import 'package:connexistechnologies/screens/report/report_main_screen.dart';
import 'package:connexistechnologies/screens/report/stop_report_screen.dart';
import 'package:connexistechnologies/screens/report/vehicle_fuel_report_screen.dart';
import 'package:connexistechnologies/screens/splash/splash.dart';
import 'package:connexistechnologies/screens/support/support_screen.dart';
import 'package:connexistechnologies/screens/test_screen.dart';
import 'package:connexistechnologies/screens/tracker/tracker_screen.dart';
import 'package:flutter/material.dart';

import 'models/basic_asset_list_model.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    MaterialPageRoute _defaultRoute =
        MaterialPageRoute(builder: (_) => LoginScreen());

    switch (settings.name) {
      case LoginScreen.id:
        return MaterialPageRoute(builder: (_) => LoginScreen());
        break;
      case SupportScreen.id:
        return MaterialPageRoute(builder: (_) => SupportScreen());
        break;
      case ForgotPasswordScreen.id:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());
        break;
      case VerifyResetPasswordCodeScreen.id:
        if (args is String) {
          return MaterialPageRoute(
              builder: (_) => VerifyResetPasswordCodeScreen(email: args));
        }
        return _defaultRoute;
        break;
      case UpdatePasswordScreen.id:
        if (args is String) {
          return MaterialPageRoute(
              builder: (_) => UpdatePasswordScreen(codeId: args));
        }
        return _defaultRoute;
        break;
      case AssetListScreen.id:
        return MaterialPageRoute(builder: (_) => AssetListScreen());
      case HomeScreen.id:
        return MaterialPageRoute(builder: (_) => HomeScreen());
        break;
      case SplashScreen.id:
        return MaterialPageRoute(builder: (_) => SplashScreen());
        break;
      case AssetDetailScreen.id:
        if (args is String) {
          return MaterialPageRoute(
              builder: (_) => AssetDetailScreen(assetId: args));
        }
        return _defaultRoute;
        break;
      case ReportMainScreen.id:
        if (args is String) {
          return MaterialPageRoute(
              builder: (_) => ReportMainScreen(
                    selectedAssetId: args,
                  ));
        }
        return _defaultRoute; // or handle an invalid argument type case
        break;
      case GenFuelTankReportScreen.id:
        return MaterialPageRoute(
            builder: (_) => GenFuelTankReportScreen(responseData: args));
        break;
      case JourneyReportScreen.id:
        return MaterialPageRoute(
            builder: (_) => JourneyReportScreen(responseData: args));
        break;
      case MovementReportScreen.id:
        return MaterialPageRoute(
            builder: (_) => MovementReportScreen(responseData: args));
      case IdleReportScreen.id:
        return MaterialPageRoute(
            builder: (_) => IdleReportScreen(responseData: args));
        break;
      case StopReportScreen.id:
        return MaterialPageRoute(
            builder: (_) => StopReportScreen(responseData: args));
        break;
      case DistanceReportScreen.id:
        return MaterialPageRoute(
            builder: (_) => DistanceReportScreen(responseData: args));
        break;
      case VehicleFuelReportScreen.id:
        return MaterialPageRoute(
            builder: (_) => VehicleFuelReportScreen(responseData: args));
        break;
      case MapScreen.id:
        return MaterialPageRoute(builder: (_) => MapScreen());
        break;
      case FollowScreen.id:
        if (args is CurrentAssetStatusModel) {
          return MaterialPageRoute(
              builder: (_) => FollowScreen(
                    currentAssetStatusModel: args,
                  ));
        }
        return _defaultRoute;
        break;
      case HistoryScreen.id:
        if (args is BasicAssetListModel) {
          return MaterialPageRoute(
              builder: (_) => HistoryScreen(selectedAsset: args));
        }
        return _defaultRoute;
        break;
      case TrackerScreen.id:
        return MaterialPageRoute(builder: (_) => TrackerScreen());
        break;
      case ProfileScreen.id:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
        break;
      case NotificationScreen.id:
        return MaterialPageRoute(builder: (_) => NotificationScreen());
        break;
      case FullMapScreen.id:
        return MaterialPageRoute(builder: (_) => FullMapScreen(data: args));
        break;
      case TestScreen.id:
        return MaterialPageRoute(builder: (_) => TestScreen());
        break;
      case AlertNotificationDetailScreen.id:
        if (args is int) {
          return MaterialPageRoute(
              builder: (_) => AlertNotificationDetailScreen(alertId: args));
        }
        return _defaultRoute;
        break;
    }

    return _defaultRoute;
  }
}
