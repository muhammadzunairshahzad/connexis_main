import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../values/styles.dart';

class HomeBar2Widget extends StatelessWidget {
  final SizingInformation sizingInformation;
  final Color bgColor;
  final String label;
  final Color labelColor;
  final num value;
  final Color valueColor;

  HomeBar2Widget({
    required this.sizingInformation,
    required this.bgColor,
    required this.label,
    required this.labelColor,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            '${value.toString()}%',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: valueColor,
              fontSize: sizingInformation.safeBlockHorizontal * 4.7,
              fontFamily: 'CeraPro Bold',
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: 3,
          ),
          Text(label,
              textAlign: TextAlign.center,
              style: Styles.descriptionStyle2(sizingInformation)),
          Container(
            height:
                (((sizingInformation.safeBlockHorizontal * 35) / 100) * value) +
                    sizingInformation.safeBlockHorizontal * 0.5,
            width: sizingInformation.safeBlockHorizontal * 20,
            margin: EdgeInsets.only(
              top: sizingInformation.safeBlockHorizontal * 2,
            ),
            color: bgColor,
          ),
        ],
      ),
    );
  }
}
