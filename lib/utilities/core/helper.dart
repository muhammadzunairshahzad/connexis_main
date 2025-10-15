import 'package:connexistechnologies/values/reports.dart';
import 'package:connexistechnologies/widgets/custom_alert_dialog.dart';
import 'package:connexistechnologies/widgets/custom_loader.dart';
import 'package:flutter/material.dart';

class Helper {
  static void showErrorAlert(BuildContext context,
      {required String title,
      required String content,
      VoidCallback? onPressed}) {
    if (context.mounted) {
      showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext dialogContext) {
          return CustomerAlertDialog(
            content: content,
            title: title,
            onPressed: onPressed,
          );
        },
      );
    }
  }

  static void showLoader(BuildContext context, GlobalKey key) {
    if (context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogContext) {
          return CustomLoader.loader(dialogContext, key);
        },
      );
    }
  }

  static void hideLoader(_keyLoader) {
    Navigator.of(_keyLoader.currentContext, rootNavigator: true).pop();
  }

  static int colorFromHex(String hexColor) {
    final hexCode = hexColor.replaceAll('#', '');
    return int.parse('FF$hexCode', radix: 16);
  }

  static List<String> reports() {
    return [
      ReportConstant.genFuelTank,
      ReportConstant.journey,
      ReportConstant.activity,
      ReportConstant.idle,
      ReportConstant.stop,
      ReportConstant.distance,
      ReportConstant.vehicleFuelTank,
    ];
  }

  static String makeGreeting() {
    int hour = DateTime.now().hour;

    String greeting = 'Good Morning';

    if (hour > 11 && hour < 16) {
      greeting = 'Good Afternoon';
    } else if (hour > 15 || hour < 5) {
      greeting = 'Good Evening';
    }

    return greeting;
  }
}
