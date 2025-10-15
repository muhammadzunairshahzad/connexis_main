import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class HomeMileageWidget extends StatefulWidget {
  final SizingInformation sizingInformation;
  final String label;
  final String operationalDays;
  final String hours;

  HomeMileageWidget({
    required this.sizingInformation,
    required this.label,
    required this.operationalDays,
    required this.hours,
  });

  @override
  _HomeMileageWidgetState createState() => _HomeMileageWidgetState();
}

class _HomeMileageWidgetState extends State<HomeMileageWidget> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(
            horizontal: widget.sizingInformation.safeBlockHorizontal * 1),
        padding: EdgeInsets.symmetric(
            vertical: widget.sizingInformation.safeBlockHorizontal * 4),
        color: AppColors.dullWhite,
        child: Column(
          children: [
            Text(
              widget.label,
              style: TextStyle(
                color: AppColors.info,
                fontFamily: 'CeraPro Bold',
                fontSize: widget.sizingInformation.safeBlockHorizontal * 4.7,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.operationalDays,
              style: TextStyle(
                color: AppColors.info,
                fontFamily: 'CeraPro Regular',
                fontSize: widget.sizingInformation.safeBlockHorizontal * 3.7,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: widget.sizingInformation.safeBlockHorizontal * 1.5,
            ),
            Text(
              '${widget.hours} hrs',
              style: TextStyle(
                color: AppColors.primary,
                fontFamily: 'CeraPro Bold',
                fontSize: widget.sizingInformation.safeBlockHorizontal * 7,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: widget.sizingInformation.safeBlockHorizontal * 1,
            ),
            Text(
              'Mileage Fuel',
              style: TextStyle(
                color: AppColors.info,
                fontFamily: 'CeraPro Bold',
                fontSize: widget.sizingInformation.safeBlockHorizontal * 3.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
