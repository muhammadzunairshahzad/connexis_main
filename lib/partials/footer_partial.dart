import 'package:connexistechnologies/screens/home/home_screen.dart';
import 'package:connexistechnologies/screens/profile/profile_screen.dart';
import 'package:connexistechnologies/screens/support/support_screen.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/pill_button.dart';
import 'package:flutter/material.dart';

class FooterPartial extends StatelessWidget {
  final SizingInformation sizingInformation;
  final bool homeActive;
  final bool profileActive;
  final bool supportActive;

  FooterPartial(
      {required this.sizingInformation,
      required this.homeActive,
      required this.supportActive,
      required this.profileActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(50),
          topRight: Radius.circular(50),
        ),
      ),
      padding: EdgeInsets.symmetric(
        vertical: sizingInformation.blockSizeVertical * 1.5,
        horizontal: sizingInformation.blockSizeHorizontal * 7,
      ),
      margin: EdgeInsets.only(
        top: sizingInformation.blockSizeVertical * 2,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          PillButton(
              sizingInformation: sizingInformation,
              text: 'Home',
              textColor: homeActive == true ? AppColors.white : AppColors.info,
              bgColor:
                  homeActive == true ? AppColors.primary : AppColors.opaque,
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context, HomeScreen.id, (route) => false),
              addIcon: homeActive,
              iconData: Icons.apps),
          PillButton(
            sizingInformation: sizingInformation,
            text: 'Profile',
            textColor: profileActive == true ? AppColors.white : AppColors.info,
            bgColor:
                profileActive == true ? AppColors.primary : AppColors.opaque,
            onPressed: () => {
              Navigator.pushNamed(context, ProfileScreen.id),
            },
            addIcon: profileActive,
            iconData: Icons.person,
          ),
          PillButton(
            sizingInformation: sizingInformation,
            text: 'Support',
            textColor: supportActive == true ? AppColors.white : AppColors.info,
            bgColor:
                supportActive == true ? AppColors.primary : AppColors.opaque,
            onPressed: () => {
              Navigator.pushNamed(context, SupportScreen.id),
            },
            addIcon: supportActive,
            iconData: Icons.call,
          ),
        ],
      ),
    );
  }
}
