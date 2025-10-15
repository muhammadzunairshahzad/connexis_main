import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class HomeTabButtonWidget extends StatelessWidget {
  final SizingInformation sizingInformation;
  final bgColor;
  final label;
  final labelColor;

  HomeTabButtonWidget(
      {required this.sizingInformation,
      this.bgColor,
      this.label,
      this.labelColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: sizingInformation.safeBlockHorizontal * 0,
        right: sizingInformation.safeBlockHorizontal * 0,
        left: sizingInformation.safeBlockHorizontal * 0,
        bottom: sizingInformation.safeBlockHorizontal * 0,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(4)),
        color: bgColor,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: sizingInformation.safeBlockHorizontal * 5,
        vertical: sizingInformation.safeBlockHorizontal * 2.5,
      ),
      child: Text(
        label,
        style: TextStyle(
            fontSize: sizingInformation.safeBlockHorizontal * 4,
            fontFamily: 'CeraPro Regular',
            color: labelColor),
      ),
    );
  }
}
