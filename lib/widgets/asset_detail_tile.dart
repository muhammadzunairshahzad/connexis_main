import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class AssetDetailTile extends StatelessWidget {
  final SizingInformation sizingInformation;
  final icon;
  final Color iconColor;
  final String label;
  final String value;

  AssetDetailTile({
    required this.sizingInformation,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: sizingInformation.safeBlockHorizontal * 100,
      margin: EdgeInsets.symmetric(
        vertical: sizingInformation.safeBlockVertical * 1,
        horizontal: sizingInformation.safeBlockHorizontal * 10,
      ),
      padding: EdgeInsets.symmetric(
        vertical: sizingInformation.safeBlockVertical * 2,
        horizontal: sizingInformation.safeBlockHorizontal * 3,
      ),
      color: AppColors.white,
      child: Row(
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: sizingInformation.safeBlockHorizontal * 6,
                color: iconColor,
              ),
              SizedBox(
                width: sizingInformation.safeBlockHorizontal * 2,
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                  fontFamily: 'CeraPro Regular',
                  color: AppColors.darkGrey,
                ),
              ),
            ],
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              // overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                fontFamily: 'CeraPro Regular',
                color: AppColors.darkGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
