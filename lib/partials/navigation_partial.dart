import 'package:connexistechnologies/screens/asset/asset_list_screen.dart';
import 'package:connexistechnologies/screens/home/home_screen.dart';
import 'package:connexistechnologies/screens/map/map_screen.dart';
import 'package:connexistechnologies/screens/report/report_main_screen.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_nav_button_widget.dart';
import 'package:flutter/material.dart';

class NavigationPartial extends StatelessWidget {
  final SizingInformation sizingInformation;
  final bool activeHomeButton;
  final bool activeStatusButton;
  final bool activeReportButton;
  final bool activeMapButton;
  final double navigationBottomPadding;

  NavigationPartial({
    required this.sizingInformation,
    this.activeHomeButton = false,
    this.activeStatusButton = false,
    this.activeReportButton = false,
    this.activeMapButton = false,
    this.navigationBottomPadding = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomNavButtonWidget(
            context: context,
            sizingInformation: sizingInformation,
            icon: Icons.home_outlined,
            title: 'HOME',
            isActive: activeHomeButton,
            onPressed: () => {
              if (!activeHomeButton)
                {
                  Navigator.pushNamedAndRemoveUntil(
                      context, HomeScreen.id, (route) => false)
                },
            },
          ),
          CustomNavButtonWidget(
            context: context,
            sizingInformation: sizingInformation,
            icon: Icons.directions_car_outlined,
            title: 'STATUS',
            isActive: activeStatusButton,
            onPressed: () => {
              if (!activeStatusButton)
                {
                  Navigator.pushNamedAndRemoveUntil(
                      context, AssetListScreen.id, (route) => false)
                },
            },
          ),
          CustomNavButtonWidget(
            context: context,
            sizingInformation: sizingInformation,
            icon: Icons.bar_chart_outlined,
            title: 'REPORTS',
            isActive: activeReportButton,
            onPressed: () => {
              if (!activeReportButton)
                {
                  Navigator.pushNamed(
                    context,
                    ReportMainScreen.id,
                    arguments: "",
                  )
                },
            },
          ),
          CustomNavButtonWidget(
            context: context,
            sizingInformation: sizingInformation,
            icon: Icons.place_outlined,
            title: 'TRACK',
            isActive: activeMapButton,
            onPressed: () => {
              if (!activeMapButton)
                {
                  Navigator.pushNamedAndRemoveUntil(
                      context, MapScreen.id, (route) => false)
                },
            },
          ),
        ],
      ),
    );
  }
}
