import 'package:connexistechnologies/screens/support/support_screen.dart';
import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_nav_button_widget.dart';
import 'package:connexistechnologies/widgets/pill_button.dart';
import 'package:connexistechnologies/widgets/white_container.dart';

/// Flutter code sample for DropdownButton

// This sample shows a `DropdownButton` with a large arrow icon,
// purple text style, and bold purple underline, whose value is one of "One",
// "Two", "Free", or "Four".
//
// ![](https://flutter.github.io/assets-for-api-docs/assets/material/dropdown_button.png)

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import 'home/widgets/asset_status_container.dart';
import 'home/widgets/frequent_tile_widget.dart';
import 'home/widgets/fuel_status_item_widget.dart';
import 'home/widgets/home_bar_2_widget.dart';
import 'home/widgets/home_mileage_container.dart';
import 'home/widgets/tab_button_widget.dart';

/// This is the main application widget.
class TestScreen extends StatelessWidget {
  static const id = '/test_screen';
  static const String _title = 'Flutter Code Sample';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _title,
      home: Scaffold(
        appBar: AppBar(title: const Text(_title)),
        body: Center(
          child: MyStatefulWidget(),
        ),
      ),
    );
  }
}

/// This is the stateful widget that the main application instantiates.
class MyStatefulWidget extends StatefulWidget {
  MyStatefulWidget({Key? key}) : super(key: key);

  @override
  _MyStatefulWidgetState createState() => _MyStatefulWidgetState();
}

/// This is the private State class that goes with MyStatefulWidget.
class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  final SecureStorage secureStorage = SecureStorage();
  String username = '';
  String dropdownValue = 'Selection of Vehicle';
  int drivingScorePercentage = 80;
  String greeting = "";

  @override
  void initState() {
    greeting = Helper.makeGreeting();
    _getName();
    super.initState();
  }

  Future<void> _getName() async {
    final name = await secureStorage.readStore('username');
    name.toString();
    setState(() {
      username = name;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseWidget(builder: (context, SizingInformation sizingInformation) {
      return Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Column(
            children: [
              _topBarContainer(sizingInformation),
              _navigationContainer(sizingInformation),
              _bodyContainer(sizingInformation),
            ],
          ),
        ),
      );
    });
  }

  _topBarContainer(SizingInformation sizingInformation) {
    return Container(
      padding: EdgeInsets.only(
        top: sizingInformation.safeBlockHorizontal * 4,
        left: sizingInformation.safeBlockHorizontal * 2,
        right: sizingInformation.safeBlockHorizontal * 3,
        bottom: sizingInformation.safeBlockHorizontal * 4,
      ),
      height: sizingInformation.safeBlockHorizontal * 22,
      width: sizingInformation.safeBlockHorizontal * 100,
      alignment: Alignment.topCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 5.0),
            alignment: Alignment.topLeft,
            width: sizingInformation.safeBlockHorizontal * 10,
            child: Image.asset(
              AssetValues.iconLogo,
              fit: BoxFit.fill,
              width: sizingInformation.safeBlockHorizontal * 10,
            ),
          ),
          Container(
            width: sizingInformation.safeBlockHorizontal * 70,
            child: Column(
              children: [
                Text(
                  ' Hi $username',
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: 'CeraPro Regular',
                    fontWeight: FontWeight.bold,
                    fontSize: sizingInformation.fonts.fourteen,
                  ),
                ),
                Text(greeting,
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: 'CeraPro Light',
                      fontWeight: FontWeight.bold,
                      fontSize: sizingInformation.fonts.twelve,
                    )),
              ],
            ),
          ),
          Container(
            alignment: Alignment.topRight,
            width: sizingInformation.safeBlockHorizontal * 8,
            child: GestureDetector(
              child: Container(
                margin: EdgeInsets.only(
                  top: sizingInformation.safeBlockHorizontal * 0.3,
                  bottom: sizingInformation.safeBlockHorizontal * 2,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.fromARGB(100, 255, 255, 255),
                ),
                child: Icon(
                  Icons.notifications_outlined,
                  size: sizingInformation.safeBlockHorizontal * 6,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _navigationContainer(SizingInformation sizingInformation) {
    return Container(
      margin: EdgeInsets.only(
        top: sizingInformation.safeBlockHorizontal * 2,
        right: sizingInformation.safeBlockHorizontal * 10,
        left: sizingInformation.safeBlockHorizontal * 10,
      ),
      // color: AppColors.orange,
      child: Row(
        children: [
          CustomNavButtonWidget(
            context: this.context,
            sizingInformation: sizingInformation,
            icon: Icons.home_outlined,
            title: 'HOME',
            isActive: true,
          ),
          CustomNavButtonWidget(
            context: this.context,
            sizingInformation: sizingInformation,
            icon: Icons.directions_car_outlined,
            title: 'STATUS',
            isActive: false,
          ),
          CustomNavButtonWidget(
            context: this.context,
            sizingInformation: sizingInformation,
            icon: Icons.bar_chart_outlined,
            title: 'REPORTS',
            isActive: false,
          ),
          CustomNavButtonWidget(
            context: this.context,
            sizingInformation: sizingInformation,
            icon: Icons.place_outlined,
            title: 'MAP',
            isActive: false,
          ),
        ],
      ),
    );
  }

  _bodyContainer(SizingInformation sizingInformation) {
    return Expanded(
      child: SingleChildScrollView(
        child: Container(
          width: sizingInformation.safeBlockHorizontal * 100,
          decoration: BoxDecoration(
            color: AppColors.dullWhite,
          ),
          margin: EdgeInsets.only(
            top: sizingInformation.safeBlockHorizontal * 10,
          ),
          child: Column(
            children: [
              Container(
                transform: Matrix4.translationValues(
                  0.0,
                  -(sizingInformation.safeBlockHorizontal * 10),
                  0.0,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: sizingInformation.safeBlockHorizontal * 7),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _searchAssetContainer(sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 10,
                      ),
                      Text(
                        'Status of Vehicle',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 4.4,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 5,
                      ),
                      _statusofAssetContainer1(sizingInformation),
                      _statusOfAssetContainer2(sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 4,
                      ),
                      _buttonContainer(sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 10,
                      ),
                      Text(
                        'Fuel Tank Status',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 4.4,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 5,
                      ),
                      _fuelTankStatusContainer(sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 10,
                      ),
                      Text(
                        'Overall Activity (Last 4 Weeks)',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 4.4,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'CeraPro Regular',
                          color: AppColors.info,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 5,
                      ),
                      _activityButtonContainer(sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 8,
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 10,
                      ),
                      Text(
                        'Most Frequent Location',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 4.4,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'CeraPro Regular',
                          color: AppColors.info,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 5,
                      ),
                      _frequentLocationContainer(sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 10,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Driving Score',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize:
                                sizingInformation.safeBlockHorizontal * 4.4,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'CeraPro Regular',
                            color: AppColors.info,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 5,
                      ),
                      _drivingScoreContainer(sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 8,
                      ),
                      Text(
                        'Violations',
                        style: TextStyle(
                          fontSize: sizingInformation.safeBlockHorizontal * 4.4,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'CeraPro Bold',
                          color: AppColors.info,
                        ),
                      ),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 5,
                      ),
                      _violationContainer(sizingInformation),
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 8,
                      ),
                      _workingHoursContainer(sizingInformation),
                    ],
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  vertical: sizingInformation.blockSizeVertical * 3,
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
                      textColor: AppColors.white,
                      bgColor: AppColors.primary,
                      onPressed: () {},
                      addIcon: true,
                    ),
                    PillButton(
                      sizingInformation: sizingInformation,
                      text: 'Profile',
                      textColor: AppColors.info,
                      bgColor: AppColors.opaque,
                      onPressed: () {},
                      addIcon: false,
                    ),
                    PillButton(
                      sizingInformation: sizingInformation,
                      text: 'Support',
                      textColor: AppColors.info,
                      bgColor: AppColors.opaque,
                      onPressed: () => {
                        Navigator.pushNamed(context, SupportScreen.id),
                      },
                      addIcon: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _searchAssetContainer(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      verticalPadding: sizingInformation.safeBlockHorizontal * 1.4,
      horizontalPadding: sizingInformation.safeBlockHorizontal * 1,
      horizontalMargin: 0,
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String?>(
              isExpanded: true,
              elevation: 16,
              value: dropdownValue,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.dullBlack,
              ),
              iconSize: sizingInformation.safeBlockHorizontal * 6,
              style: TextStyle(
                color: AppColors.dullBlack,
                fontWeight: FontWeight.bold,
                fontFamily: 'CeraPro Regular',
                fontSize: sizingInformation.safeBlockHorizontal * 3.7,
              ),
              onChanged: (String? newValue) {
                setState(() {
                  dropdownValue = newValue!;
                });
              },
              items: <String>[
                'Selection of Vehicle',
                'Two',
                'Free',
                'Four',
                'Five'
              ].map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 2,
          ),
          Text(
            'Last report location of your vehicle is, 0.01 km away from 15, johar town block D2, lahore on tuesday 11 august 2020 at 12:28 PM',
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 3.6,
              fontFamily: 'CeraPro Regular',
              color: AppColors.dullBlack,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: sizingInformation.safeBlockHorizontal * 5,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'LEB-18-921',
                  style: TextStyle(
                    fontSize: sizingInformation.safeBlockHorizontal * 4,
                    fontWeight: FontWeight.bold,
                    color: AppColors.dullBlack,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(
                        sizingInformation.safeBlockHorizontal * 1,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(
                          sizingInformation.safeBlockHorizontal * 0.5,
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          padding: EdgeInsets.all(
                              sizingInformation.safeBlockHorizontal * 1),
                          child: FaIcon(
                            FontAwesomeIcons.key,
                            color: AppColors.white,
                            size: sizingInformation.safeBlockHorizontal * 3,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: sizingInformation.safeBlockHorizontal * 2,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Speed 25km',
                          style: TextStyle(
                            fontSize:
                                sizingInformation.safeBlockHorizontal * 3.7,
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          height: sizingInformation.safeBlockHorizontal * 0.2,
                        ),
                        Text(
                          'Status: Stop',
                          style: TextStyle(
                            color: AppColors.info,
                            fontSize:
                                sizingInformation.safeBlockHorizontal * 3.5,
                          ),
                        )
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusofAssetContainer1(SizingInformation sizingInformation) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        AssetStatusWidget(
          sizingInformation: sizingInformation,
          isPrimary: true,
          isFirst: true,
          isLast: false,
          icon: Icons.speed,
          iconColor: AppColors.white,
          iconSize: 6.7,
          label: 'Mileage Today',
          value: '4500 km',
        ),
        AssetStatusWidget(
          sizingInformation: sizingInformation,
          isPrimary: false,
          isFirst: false,
          isLast: false,
          icon: FontAwesomeIcons.carSide,
          iconColor: AppColors.grey,
          iconSize: 6.7,
          label: 'Odo Reading',
          value: '4500 KM',
        ),
        AssetStatusWidget(
          sizingInformation: sizingInformation,
          isPrimary: false,
          isFirst: false,
          isLast: true,
          icon: FontAwesomeIcons.mugHot,
          iconColor: AppColors.orange,
          iconSize: 6.7,
          label: 'Consumption',
          value: '4500 ltr',
        ),
      ],
    );
  }

  Widget _statusOfAssetContainer2(SizingInformation sizingInformation) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        AssetStatusWidget(
          sizingInformation: sizingInformation,
          isPrimary: false,
          isFirst: true,
          isLast: false,
          icon: Icons.local_gas_station_outlined,
          iconColor: AppColors.brightGreen,
          iconSize: 6.7,
          label: 'Fuel',
          value: '8500 ltr',
        ),
        AssetStatusWidget(
          sizingInformation: sizingInformation,
          isPrimary: false,
          isFirst: false,
          isLast: false,
          icon: FontAwesomeIcons.temperatureLow,
          iconColor: AppColors.seaGreen,
          iconSize: 6.7,
          label: 'Temperature',
          value: '45 C',
        ),
        AssetStatusWidget(
          sizingInformation: sizingInformation,
          isPrimary: false,
          isFirst: false,
          isLast: true,
          icon: FontAwesomeIcons.doorOpen,
          iconColor: AppColors.brightPurple,
          iconSize: 6.7,
          label: 'Door',
          value: 'Open',
        ),
      ],
    );
  }

  Widget _buttonContainer(SizingInformation sizingInformation) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: sizingInformation.safeBlockHorizontal * 4.7,
      ),
      color: AppColors.silver,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            'Follow',
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 3.7,
              color: AppColors.primary,
              fontFamily: 'CeraPro Regular',
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'History',
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 3.7,
              color: AppColors.dullBlack,
              fontFamily: 'CeraPro Regular',
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Reports',
            style: TextStyle(
              fontSize: sizingInformation.safeBlockHorizontal * 3.7,
              color: AppColors.dullBlack,
              fontFamily: 'CeraPro Regular',
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _fuelTankStatusContainer(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      horizontalMargin: 0,
      child: Column(
        children: [
          FuelStatusItemWidget(
            sizingInformation: sizingInformation,
            iconColor: AppColors.primary,
            label: 'Tank Volume',
            value: '2600 Ltr',
          ),
          FuelStatusItemWidget(
            sizingInformation: sizingInformation,
            iconColor: AppColors.brightGreen,
            label: 'Filling IN',
            value: '570 Ltr',
          ),
          FuelStatusItemWidget(
            sizingInformation: sizingInformation,
            iconColor: AppColors.yellow,
            label: 'Pouring Off',
            value: '1600 Ltr',
          ),
          FuelStatusItemWidget(
            sizingInformation: sizingInformation,
            iconColor: AppColors.blueGrey,
            label: 'Consumption',
            value: '570 Ltr',
          ),
        ],
      ),
    );
  }

  Widget _activityButtonContainer(SizingInformation sizingInformation) {
    return Row(
      children: [
        HomeTabButtonWidget(
          sizingInformation: sizingInformation,
          bgColor: AppColors.primary,
          label: 'Mileage',
          labelColor: AppColors.white,
        ),
        SizedBox(
          width: sizingInformation.safeBlockHorizontal * 2,
        ),
        HomeTabButtonWidget(
          sizingInformation: sizingInformation,
          bgColor: AppColors.silver,
          label: 'Fuel',
          labelColor: AppColors.dullBlack,
        ),
        SizedBox(
          width: sizingInformation.safeBlockHorizontal * 2,
        ),
        HomeTabButtonWidget(
          sizingInformation: sizingInformation,
          bgColor: AppColors.silver,
          label: 'Driving Score',
          labelColor: AppColors.dullBlack,
        ),
      ],
    );
  }

  Widget _frequentLocationContainer(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      horizontalMargin: 0,
      verticalPadding: 6,
      horizontalPadding: 4,
      child: Column(
        children: [
          HomeFrequentTileWidget(
            sizingInformation: sizingInformation,
            label1: '350, Johar town Block F1, Lahore',
            label2: '45',
          ),
          Divider(
            height: sizingInformation.safeBlockHorizontal * 10,
            thickness: sizingInformation.safeBlockHorizontal * 0.3,
            color: AppColors.silver,
          ),
          HomeFrequentTileWidget(
            sizingInformation: sizingInformation,
            label1: '350, Johar town Block F1, Lahore',
            label2: '45',
          ),
          Divider(
            height: sizingInformation.safeBlockHorizontal * 10,
            thickness: sizingInformation.safeBlockHorizontal * 0.3,
            color: AppColors.silver,
          ),
          HomeFrequentTileWidget(
            sizingInformation: sizingInformation,
            label1: '350, Johar town Block F1, Lahore',
            label2: '45',
          ),
          Divider(
            height: sizingInformation.safeBlockHorizontal * 10,
            thickness: sizingInformation.safeBlockHorizontal * 0.3,
            color: AppColors.silver,
          ),
          HomeFrequentTileWidget(
            sizingInformation: sizingInformation,
            label1: '350, Johar town Block F1, Lahore',
            label2: '45',
          ),
        ],
      ),
    );
  }

  Widget _drivingScoreContainer(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      horizontalMargin: 0,
      // verticalPadding: 0,
      child: Container(
        // transform: Matrix4.translationValues(
        //   0.0,
        //   -(sizingInformation.safeBlockHorizontal * 14),
        //   0.0,
        // ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.brightGreen,
                    shape: BoxShape.circle,
                  ),
                  padding:
                      EdgeInsets.all(sizingInformation.safeBlockHorizontal * 2),
                  child: Icon(
                    Icons.sentiment_satisfied_alt,
                    color: AppColors.white,
                    size: sizingInformation.safeBlockHorizontal * 8,
                  ),
                ),
                CircularPercentIndicator(
                  radius: sizingInformation.safeBlockHorizontal * 25,
                  lineWidth: sizingInformation.safeBlockHorizontal * 5,
                  reverse: true,
                  percent: 0.01 * drivingScorePercentage,
                  center: Text(
                    "${drivingScorePercentage.toString()}%",
                    style: TextStyle(
                      fontSize: sizingInformation.safeBlockHorizontal * 5,
                      fontWeight: FontWeight.w900,
                      fontFamily: 'CeraPro Bold',
                      color: AppColors.info2,
                    ),
                  ),
                  progressColor: AppColors.info2,
                  backgroundColor: AppColors.white,
                  circularStrokeCap: CircularStrokeCap.butt,
                  animation: true,
                  widgetIndicator: Align(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.white,
                      ),
                      padding: EdgeInsets.all(
                          sizingInformation.safeBlockHorizontal * 1.5),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.orange,
                        ),
                        width: sizingInformation.safeBlockHorizontal * 3.8,
                      ),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.info2,
                    shape: BoxShape.circle,
                  ),
                  padding:
                      EdgeInsets.all(sizingInformation.safeBlockHorizontal * 2),
                  child: Icon(
                    Icons.arrow_upward,
                    color: AppColors.white,
                    size: sizingInformation.safeBlockHorizontal * 8,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 5,
            ),
            Text(
              'Severe overspeed lorem dollar violation',
              style: TextStyle(
                fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                fontFamily: 'CeraPro Regular',
                fontWeight: FontWeight.bold,
                color: AppColors.info,
              ),
            ),
            SizedBox(
              height: sizingInformation.safeBlockHorizontal * 2,
            ),
            Text(
              'Driver carefully force to be ament',
              style: TextStyle(
                fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                fontFamily: 'CeraPro Regular',
                fontWeight: FontWeight.bold,
                color: AppColors.info,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _violationContainer(SizingInformation sizingInformation) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        HomeBar2Widget(
          sizingInformation: sizingInformation,
          bgColor: AppColors.primary,
          label: 'Over Speed',
          labelColor: AppColors.info2,
          value: 35,
          valueColor: AppColors.primary,
        ),
        SizedBox(
          width: sizingInformation.safeBlockHorizontal * 2,
        ),
        HomeBar2Widget(
          sizingInformation: sizingInformation,
          bgColor: AppColors.info2,
          label: 'Excess Idling',
          labelColor: AppColors.info2,
          value: 20,
          valueColor: AppColors.yellow,
        ),
        SizedBox(
          width: sizingInformation.safeBlockHorizontal * 2,
        ),
        HomeBar2Widget(
          sizingInformation: sizingInformation,
          bgColor: AppColors.info2,
          label: 'Harsh Braking',
          labelColor: AppColors.info2,
          value: 10,
          valueColor: AppColors.info2,
        ),
        SizedBox(
          width: sizingInformation.safeBlockHorizontal * 2,
        ),
        HomeBar2Widget(
          sizingInformation: sizingInformation,
          bgColor: AppColors.info2,
          label: 'Harsh Cornernny',
          labelColor: AppColors.info2,
          value: 3.5,
          valueColor: AppColors.brightGreen,
        ),
      ],
    );
  }

  Widget _workingHoursContainer(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      horizontalMargin: 0,
      verticalPadding: 3,
      child: Column(
        children: [
          Row(
            children: [
              HomeMileageWidget(
                sizingInformation: sizingInformation,
                label: 'Business Hrs',
                operationalDays: 'Mon. to Sat.',
                hours: '960',
              ),
              HomeMileageWidget(
                sizingInformation: sizingInformation,
                label: 'Private Hrs',
                operationalDays: 'Mon. to Sat.',
                hours: '960',
              ),
            ],
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 3,
          ),
          RichText(
            text: TextSpan(
              text: 'Default Business Hours: ',
              style: TextStyle(
                color: AppColors.info,
                fontFamily: 'CeraPro Light',
                fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                fontWeight: FontWeight.bold,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: '9am - 5pm',
                  style: TextStyle(
                    fontFamily: 'CeraPro Bold',
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: sizingInformation.safeBlockHorizontal * 1,
          ),
        ],
      ),
    );
  }
}
