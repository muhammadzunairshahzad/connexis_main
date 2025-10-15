import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

import '../../../values/styles.dart';

class FuelStatusItemWidget extends StatefulWidget {
  final SizingInformation sizingInformation;
  final Color iconColor;
  final String label;
  final String value;

  FuelStatusItemWidget(
      {required this.sizingInformation,
      required this.iconColor,
      required this.label,
      required this.value});

  @override
  _FuelStatusItemWidgetState createState() => _FuelStatusItemWidgetState();
}

class _FuelStatusItemWidgetState extends State<FuelStatusItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          vertical: widget.sizingInformation.safeBlockHorizontal * 2,
          horizontal: widget.sizingInformation.safeBlockVertical * 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Container(
              child: Row(
                children: [
                  Icon(
                    Icons.trip_origin_outlined,
                    color: widget.iconColor,
                    size: widget.sizingInformation.safeBlockHorizontal * 3.7,
                  ),
                  SizedBox(
                    width: widget.sizingInformation.safeBlockHorizontal * 4,
                  ),
                  Text(
                    widget.label,
                    style: Styles.descriptionStyle(widget.sizingInformation),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Text(
              widget.value,
              textAlign: TextAlign.right,
              style: Styles.descriptionStyle(widget.sizingInformation),
            ),
          ),
        ],
      ),
    );
  }
}
