import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class CustomFixWidthButton extends StatelessWidget {
  final SizingInformation sizingInformation;
  final double width;
  final String text;
  final VoidCallback onPressed;
  final Color bgColor;
  final Color textColor;

  CustomFixWidthButton({
    required this.sizingInformation,
    required this.width,
    required this.text,
    required this.textColor,
    required this.bgColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: sizingInformation.safeBlockVertical * 4.5,
      child: Material(
        elevation: 1.0,
        shadowColor: bgColor,
        color: bgColor,
        borderRadius: BorderRadius.circular(3.0),
        child: MaterialButton(
          highlightColor: Color(0x00FFFF),
          onPressed: onPressed,
          minWidth: width,
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: sizingInformation.safeBlockHorizontal * 4,
              fontFamily: 'CeraPro Regular',
            ),
          ),
        ),
      ),
    );
  }
}
