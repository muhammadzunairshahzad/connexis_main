import 'package:connexistechnologies/values/colors.dart';
import 'package:flutter/material.dart';

import 'base_widget.dart';

Widget CustomSelectionWidget({
  required SizingInformation sizingInformation,
  required VoidCallback onPressed,
  int? id,
  required String title,
  dynamic selectedItem,
  bool isFirst = false,
  bool isLast = false,
}) {
  return GestureDetector(
    onTap: onPressed,
    child: Container(
      width: sizingInformation.safeBlockHorizontal * 100,
      padding: EdgeInsets.symmetric(
        horizontal: sizingInformation.safeBlockHorizontal * 4,
      ),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * (isFirst ? 5 : 2),
          ),
          Text(
            title,
            style: TextStyle(
              color: selectedItem == (id ?? title)
                  ? AppColors.primary
                  : AppColors.dullBlack,
              fontSize: sizingInformation.safeBlockHorizontal * 3,
              fontFamily: 'CeraPro Regular',
            ),
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 1,
          ),
          if (!isLast)
            Divider(
              color: AppColors.info,
              thickness: sizingInformation.safeBlockHorizontal * 0.1,
            ),
          if (isLast)
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * (isLast ? 5 : 2),
            ),
        ],
      ),
    ),
  );
}
