import 'package:connexistechnologies/values/colors.dart';
import 'package:flutter/material.dart';

import 'base_widget.dart';

class CustomFullWidthOutlineButton extends StatelessWidget {
  final SizingInformation sizingInformation;
  final String text;
  final VoidCallback onPressed;

  CustomFullWidthOutlineButton(
      {required this.sizingInformation,
      required this.text,
      required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1.0,
      borderRadius: BorderRadius.circular(3.0),
      child: MaterialButton(
        onPressed: onPressed,
        minWidth: double.infinity,
        padding: EdgeInsets.all(17.0),
        child: Text(
          text,
          style: TextStyle(
            color: AppColors.primary,
            fontSize: sizingInformation.fonts.fourteen,
            fontFamily: 'CeraPro Regular',
          ),
        ),
      ),
    );
  }
}
