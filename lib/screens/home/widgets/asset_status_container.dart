import 'package:connexistechnologies/screens/home/home_screen_methods.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

import '../../../values/styles.dart';

class AssetStatusWidget extends StatefulWidget {
  final SizingInformation sizingInformation;
  final bool isPrimary;
  final bool isFirst;
  final bool isLast;
  final IconData icon;
  final Color iconColor;
  final double iconSize;
  final String label;
  final String value;
  final bool? showError;

  AssetStatusWidget({
    required this.sizingInformation,
    required this.isPrimary,
    required this.isFirst,
    required this.isLast,
    required this.icon,
    required this.iconColor,
    required this.iconSize,
    required this.label,
    required this.value,
    this.showError,
  });

  @override
  _AssetStatusWidgetState createState() => _AssetStatusWidgetState();
}

class _AssetStatusWidgetState extends State<AssetStatusWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.showError!) {
          HomeScreenMethods.showNoVehicleSelectError(this.context);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: widget.isPrimary ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        margin: EdgeInsets.only(
          top: widget.sizingInformation.safeBlockHorizontal * 1,
          right: widget.sizingInformation.safeBlockHorizontal *
              (widget.isLast ? 0 : 1.3),
          left: widget.sizingInformation.safeBlockHorizontal *
              (widget.isFirst ? 0 : 1.3),
          bottom: widget.sizingInformation.safeBlockHorizontal * 1,
        ),
        padding:
            EdgeInsets.all(widget.sizingInformation.safeBlockHorizontal * 3),
        height: widget.sizingInformation.safeBlockHorizontal * 27.8,
        width: widget.sizingInformation.safeBlockHorizontal * 26.8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              widget.icon,
              size: widget.sizingInformation.safeBlockHorizontal *
                  widget.iconSize,
              color: widget.iconColor,
            ),
            SizedBox(
              height: widget.sizingInformation.safeBlockVertical * 1.2,
            ),
            Text(
              widget.label,
              style: Styles.descriptionStyle(widget.sizingInformation),
            ),
            SizedBox(
              height: widget.sizingInformation.safeBlockVertical * 0.5,
            ),
            Text(
              widget.value,
              style: Styles.descriptionStyle(widget.sizingInformation),
            ),
          ],
        ),
      ),
    );
  }
}
