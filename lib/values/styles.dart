import 'package:flutter/material.dart';

import 'colors.dart';

class Styles {
  static final kTextFormFieldStyle = (sizingInformation,) => TextStyle(
        color: AppColors.black,
        fontSize: sizingInformation.fonts.fourteen,
        fontFamily: 'CeraPro Regular',
      );

  static final kTextFormFieldDecoration =
      (sizingInformation, String hintText, IconData icon) => InputDecoration(
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.info),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.black),
            ),
            hintText: hintText,
            hintStyle: TextStyle(
              color: AppColors.black,
              fontFamily: 'CeraPro Light',
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: sizingInformation.fonts.fourteen,
              ),
            ),
          );

  static final kTextFormFieldDecoration2 =
      (sizingInformation, String hintText) => InputDecoration(
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.info),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColors.black),
            ),
            hintText: hintText,
            hintStyle: TextStyle(
              color: AppColors.black,
              fontFamily: 'CeraPro Light',
            ),
          );

  static final kLabelTwelve = (fontSize, color) => TextStyle(
        color: color,
        fontSize: fontSize,
        fontFamily: 'CeraPro Regular',
      );
  static final descriptionStyle = (sizingInformation) => TextStyle(
        fontSize: sizingInformation.safeBlockHorizontal * 3,
        fontFamily: 'CeraPro Regular',
        color: AppColors.dullBlack,
      );
  static final descriptionStyle2 = (sizingInformation) => TextStyle(
        fontSize: sizingInformation.safeBlockHorizontal * 2.5,
        fontFamily: 'CeraPro Regular',
        color: AppColors.dullBlack,
      );
  static final headingStyle = (sizingInformation) => TextStyle(
        fontSize: sizingInformation.safeBlockHorizontal * 4.4,
        fontWeight: FontWeight.bold,
      );
}
