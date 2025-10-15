import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class InfoLabel extends StatelessWidget {
  final SizingInformation sizingInformation;
  final int no;
  final String title;
  final titleColor;
  final VoidCallback onTap;

  InfoLabel(
      {required this.sizingInformation,
      required this.no,
      required this.title,
      this.titleColor,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: sizingInformation.safeBlockHorizontal * 12,
        width: sizingInformation.safeBlockHorizontal * 13,
        child: Column(
          children: [
            Text(
              (no < 10) ? ("0" + no.toString()) : no.toString(),
              style: TextStyle(
                color: AppColors.info2,
                fontSize: sizingInformation.safeBlockHorizontal * 3,
              ),
            ),
            SizedBox(height: sizingInformation.safeBlockVertical * 1),
            Text(
              title,
              style: TextStyle(
                color: titleColor,
                fontSize: sizingInformation.safeBlockHorizontal * 3,
                fontFamily: 'CeraPro Regular',
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
