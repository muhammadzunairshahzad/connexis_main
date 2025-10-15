import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class CustomFullWidthButton extends StatelessWidget {
  final SizingInformation sizingInformation;
  final String text;
  final VoidCallback onPressed;

  CustomFullWidthButton(
      {required this.sizingInformation,
      required this.text,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1.0,
      shadowColor: AppColors.primary,
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(3.0),
      child: MaterialButton(
        highlightColor: Color(0x00FFFF),
        onPressed: onPressed,
        minWidth: double.infinity,
        padding: EdgeInsets.all(17.0),
        child: Text(
          text,
          style: TextStyle(
            color: AppColors.white,
            fontSize: sizingInformation.fonts.fourteen,
            fontFamily: 'CeraPro Regular',
          ),
        ),
      ),
    );
  }
}
