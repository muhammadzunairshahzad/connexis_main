import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class CustomNavButtonWidget extends StatelessWidget {
  final context;
  final SizingInformation sizingInformation;
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback? onPressed;

  CustomNavButtonWidget({
    required this.context,
    required this.sizingInformation,
    required this.icon,
    required this.title,
    required this.isActive,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: sizingInformation.safeBlockHorizontal * 18,
        width: sizingInformation.safeBlockHorizontal * 20,
        // color: AppColors.black,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: sizingInformation.safeBlockHorizontal * 7,
              color: isActive ? AppColors.white : AppColors.opaqueWhite,
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 1,
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: sizingInformation.safeBlockHorizontal * 4,
                fontFamily: 'CeraPro Regular',
                fontWeight: FontWeight.bold,
                color: isActive ? AppColors.white : AppColors.opaqueWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
