import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:flutter/cupertino.dart';

class HomeScreenMethods {
  static showNoVehicleSelectError(context) => Helper.showErrorAlert(
        context,
        title: 'Error',
        content: 'Please select vehicle from list first.',
        onPressed: () {
          Navigator.pop(context);
        },
      );

  static showNoDateSelectError(context) => Helper.showErrorAlert(
        context,
        title: 'Error',
        content: 'Please select date first.',
        onPressed: () {
          Navigator.pop(context);
        },
      );

  static showDurationSelectError(context) => Helper.showErrorAlert(
        context,
        title: 'Error',
        content: 'Please select duration first.',
        onPressed: () {
          Navigator.pop(context);
        },
      );
}
