import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class HomeFrequentTileWidget extends StatelessWidget {
  final SizingInformation sizingInformation;
  final String label1;
  final String label2;

  HomeFrequentTileWidget(
      {required this.sizingInformation,
      required this.label1,
      required this.label2});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label1,
                style: TextStyle(
                  color: AppColors.info,
                  fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: sizingInformation.safeBlockVertical * 1,
              ),
              RichText(
                text: TextSpan(
                  text: 'Visited ',
                  style: TextStyle(
                    color: AppColors.info,
                    fontSize: sizingInformation.safeBlockHorizontal * 3.6,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                        text: label2,
                        style: TextStyle(color: AppColors.primary)),
                    TextSpan(text: '  times in past 4 weeks'),
                  ],
                ),
              ),
            ],
          ),
        ),
        Icon(
          Icons.keyboard_arrow_right,
          size: sizingInformation.safeBlockHorizontal * 6,
          color: AppColors.info,
        ),
      ],
    );
  }
}
