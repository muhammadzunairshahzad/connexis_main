import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class MasterLayout extends StatelessWidget {
  final SizingInformation sizingInformation;
  final List<Widget> childrenWidget;

  MasterLayout({required this.sizingInformation, required this.childrenWidget});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: sizingInformation.safeBlockVertical * 100,
            width: sizingInformation.safeBlockHorizontal * 100,
            color: AppColors.dullWhite,
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: sizingInformation.safeBlockVertical * 4),
              child: Stack(
                children: childrenWidget,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
