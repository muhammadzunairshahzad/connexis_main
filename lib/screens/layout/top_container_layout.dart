import 'package:connexistechnologies/values/colors.dart';
import 'package:flutter/material.dart';

class TopContainerLayout extends StatelessWidget {
  final sizingInformation;
  final Widget childWidget;

  TopContainerLayout(
      {@required this.sizingInformation, required this.childWidget});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: ((sizingInformation.safeBlockVertical * 30) / 100) * 12,
      ),
      width: sizingInformation.safeBlockHorizontal * 100,
      height: sizingInformation.safeBlockVertical * 30,
      color: AppColors.primary,
      alignment: Alignment.topCenter,
      child: childWidget,
    );
  }
}
