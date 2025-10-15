import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class BackgroundPartial extends StatelessWidget {
  final SizingInformation sizingInformation;
  final double? topBarHeight;

  BackgroundPartial({required this.sizingInformation, this.topBarHeight});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height:
              sizingInformation.safeBlockHorizontal * (this.topBarHeight ?? 52),
          width: sizingInformation.safeBlockHorizontal * 100,
          color: AppColors.primary,
        ),
        Expanded(
          child: Container(
            color: AppColors.dullWhite,
          ),
        )
      ],
    );
  }
}
