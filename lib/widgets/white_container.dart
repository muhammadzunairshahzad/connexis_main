import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WhiteContainerWidget extends StatelessWidget {
  final SizingInformation sizingInformation;
  final Widget child;
  final double? verticalPadding;
  final double? horizontalPadding;
  final double? horizontalMargin;
  final double? verticalMargin;

  WhiteContainerWidget({
    required this.sizingInformation,
    required this.child,
    this.horizontalPadding,
    this.verticalPadding,
    this.horizontalMargin,
    this.verticalMargin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.all(
            Radius.circular(sizingInformation.safeBlockHorizontal * 1.5)),
      ),
      margin: EdgeInsets.symmetric(
        horizontal: sizingInformation.safeBlockHorizontal *
            (this.horizontalMargin ?? 7),
        vertical:
            sizingInformation.safeBlockHorizontal * (this.verticalMargin ?? 0),
      ),
      padding: EdgeInsets.symmetric(
        vertical:
            sizingInformation.safeBlockHorizontal * (this.verticalPadding ?? 2),
        horizontal: sizingInformation.safeBlockHorizontal *
            (this.horizontalPadding ?? 2),
      ),
      child: child,
    );
  }
}
