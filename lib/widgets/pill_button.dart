import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class PillButton extends StatelessWidget {
  final SizingInformation sizingInformation;
  final Color bgColor;
  final Color textColor;
  final String text;
  final VoidCallback onPressed;
  final bool addIcon;
  final IconData? iconData;

  PillButton({
    required this.sizingInformation,
    required this.text,
    required this.textColor,
    required this.bgColor,
    required this.onPressed,
    required this.addIcon,
    this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1.0,
      shadowColor: bgColor,
      color: bgColor,
      borderRadius:
          BorderRadius.circular(sizingInformation.safeBlockHorizontal * 25.0),
      child: SizedBox(
        height: sizingInformation.safeBlockHorizontal * 11.5,
        child: MaterialButton(
          highlightColor: Color(0x00FFFF),
          onPressed: onPressed,
          minWidth: sizingInformation.safeBlockHorizontal * 4,
          padding: EdgeInsets.symmetric(
            horizontal: sizingInformation.safeBlockHorizontal * 4,
          ),
          child: Row(
            children: [
              if (addIcon == true)
                Icon(
                  iconData,
                  size: sizingInformation.safeBlockHorizontal * 5,
                  color: AppColors.white,
                ),
              SizedBox(
                width: sizingInformation.safeBlockHorizontal * 1,
              ),
              Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: sizingInformation.safeBlockHorizontal * 4,
                  fontFamily: 'CeraPro Regular',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
