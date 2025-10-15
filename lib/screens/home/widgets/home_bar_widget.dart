import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/values/styles.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class HomeBarWidget extends StatelessWidget {
  final SizingInformation sizingInformation;
  final Color bgColor;
  final barHeight;
  final num value;
  final String barLabel;
  final String bottomlabel;
  final String bottomInfoLabel1;
  final String bottomInfoLabel2;

  HomeBarWidget({
    required this.sizingInformation,
    required this.bgColor,
    required this.barHeight,
    required this.value,
    required this.barLabel,
    required this.bottomlabel,
    required this.bottomInfoLabel1,
    required this.bottomInfoLabel2,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle _kBottomLabelInfoStyle = TextStyle(
      fontFamily: 'CeraPro Regular',
      fontSize: sizingInformation.safeBlockHorizontal * 3.7,
      color: AppColors.lightGrey,
      fontWeight: FontWeight.bold,
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          value.toString(),
          style: Styles.descriptionStyle(sizingInformation),
        ),
        Container(
          height:
              ((sizingInformation.safeBlockHorizontal * 35) / 100) * barHeight,
          width: sizingInformation.safeBlockHorizontal * 15,
          margin: EdgeInsets.symmetric(
            vertical: sizingInformation.safeBlockHorizontal * 2,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: sizingInformation.safeBlockHorizontal * 2,
          ),
          color: bgColor,
          child: barLabel != null
              ? Center(
                  child: Text(
                    barLabel,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: sizingInformation.safeBlockHorizontal * 3.5,
                    ),
                  ),
                )
              : null,
        ),
        Text(
          bottomlabel,
          style: Styles.descriptionStyle(sizingInformation),
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 2,
        ),
        Text(
          bottomInfoLabel1,
          style: Styles.descriptionStyle(sizingInformation),
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 1,
        ),
        Text(
          bottomInfoLabel2,
          style: Styles.descriptionStyle(sizingInformation),
        ),
      ],
    );
  }
}
