import 'package:connexistechnologies/values/colors.dart';
import 'package:flutter/material.dart';

class CustomTile extends StatelessWidget {
  final sizingInformation;
  final String title;
  final String subTitle;

  CustomTile(
      {required this.sizingInformation,
      required this.title,
      required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10.0,
        vertical: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 4.4,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: sizingInformation.blockSizeVertical * 0.5,
          ),
          Text(
            subTitle,
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 3,
              fontFamily: 'CeraPro Regular',
              color: AppColors.dullBlack,
            ),
          )
        ],
      ),
    );
  }
}
