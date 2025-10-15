import 'package:connexistechnologies/partials/navigation_partial.dart';
import 'package:connexistechnologies/partials/top_bar_partial.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

class HeaderPartial extends StatelessWidget {
  final SizingInformation sizingInformation;
  final bool activeHomeButton;
  final bool showAppBar;
  final bool activeStatusButton;
  final bool activeMapButton;
  final bool activeReportButton;
  final double navigationBottomPadding;
  final addNavigation;
  final addBottomPadding;
  final isNotificationButtonActive;

  HeaderPartial({
    required this.sizingInformation,
    this.activeHomeButton = false,
    this.showAppBar = true,
    this.activeReportButton = false,
    this.activeMapButton = false,
    this.activeStatusButton = false,
    this.navigationBottomPadding = 0,
    this.addNavigation = true,
    this.addBottomPadding = false,
    this.isNotificationButtonActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showAppBar == true)
          AnimatedSwitcher(
            switchInCurve: Curves.elasticIn,
            switchOutCurve: Curves.easeInOut,
            duration: const Duration(seconds: 1),
            reverseDuration: const Duration(seconds: 11),
            child: TopBarPartial(
              sizingInformation: sizingInformation,
              isNotificationButtonActive: isNotificationButtonActive,
            ),
          ),
        if (addNavigation == true)
          NavigationPartial(
            sizingInformation: sizingInformation,
            activeHomeButton: activeHomeButton,
            activeStatusButton: activeStatusButton,
            activeMapButton: activeMapButton,
            activeReportButton: activeReportButton,
            navigationBottomPadding: navigationBottomPadding,
          ),
        if (addBottomPadding == true)
          Container(
            color: AppColors.primary,
            height: sizingInformation.safeBlockHorizontal * 5,
            width: sizingInformation.safeBlockHorizontal * 100,
          )
      ],
    );
  }
}
