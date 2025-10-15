import 'package:connexistechnologies/partials/top_bar_partial.dart';
import 'package:connexistechnologies/screens/fullMap/fullMapScreen.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/material.dart';

class JourneyReportScreen extends StatelessWidget {
  static const id = 'journey_report_screen';
  final dynamic responseData;

  JourneyReportScreen({required this.responseData});

  @override
  Widget build(BuildContext context) {
    return BaseWidget(builder: (context, SizingInformation sizingInformation) {
      return Scaffold(
        backgroundColor: AppColors.primary,
        body: SafeArea(
          child: Column(
            children: [
              TopBarPartial(
                sizingInformation: sizingInformation,
              ),
              Expanded(
                  child: Container(
                color: AppColors.dullWhite,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: sizingInformation.safeBlockHorizontal * 5,
                      ),
                      for (var pool in responseData['reportData'])
                        _poolContainer(
                          context: context,
                          sizingInformation: sizingInformation,
                          title: pool['start_time'],
                          startDateTime: pool['start_time'],
                          startLat: pool['start_lat'].toString(),
                          startLong: pool['start_long'].toString(),
                          endDateTime: pool['end_time'],
                          endLat: pool['end_lat'].toString(),
                          endLong: pool['end_long'].toString(),
                          distance: pool['distance'].toString(),
                          maxSpeed: pool['max_speed'].toString(),
                          duration: pool['duration'],
                        ),
                    ],
                  ),
                ),
              ))
            ],
          ),
        ),
      );
    });
  }

  _poolContainer({
    required BuildContext context,
    required SizingInformation sizingInformation,
    required String title,
    required String startDateTime,
    required String startLat,
    required String startLong,
    required String endDateTime,
    required String endLat,
    required String endLong,
    required String distance,
    required String maxSpeed,
    required String duration,
  }) {
    TextStyle _klabelStyles = TextStyle(
      color: AppColors.black,
      fontFamily: 'CeraPro Regular',
      fontWeight: FontWeight.bold,
      fontSize: sizingInformation.safeBlockHorizontal * 3.7,
    );
    TextStyle _kValueStyles = TextStyle(
      fontFamily: 'CeraPro Regular',
      fontSize: sizingInformation.safeBlockHorizontal * 3.7,
    );

    return Column(
      children: [
        WhiteContainerWidget(
          sizingInformation: sizingInformation,
          horizontalPadding: 0,
          verticalPadding: 0,
          child: Column(
            children: [
              ClipRRect(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: sizingInformation.safeBlockHorizontal * 5,
                    horizontal: sizingInformation.safeBlockHorizontal * 2,
                  ),
                  margin: const EdgeInsets.only(bottom: 6.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.lightGrey,
                        offset: Offset(0.0, 1.0), //(x,y)
                        blurRadius: 6.0,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.trip_origin,
                            color: AppColors.primary,
                            size: sizingInformation.safeBlockHorizontal * 6,
                          ),
                          SizedBox(
                            width: sizingInformation.safeBlockHorizontal * 2,
                          ),
                          Text(
                            title,
                            style: TextStyle(
                              fontFamily: 'CeraPro Regular',
                              fontSize:
                                  sizingInformation.safeBlockHorizontal * 3.7,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.emoji_transportation,
                        color: AppColors.primary,
                        size: sizingInformation.safeBlockHorizontal * 7,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: sizingInformation.safeBlockHorizontal * 3,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                    horizontal: sizingInformation.safeBlockHorizontal * 2),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.query_builder,
                              size: sizingInformation.safeBlockHorizontal * 5,
                              color: AppColors.primary,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 1,
                            ),
                            Text(
                              'Start Time',
                              style: _klabelStyles,
                            ),
                          ],
                        ),
                        Expanded(
                          child: Text(
                            startDateTime,
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.place,
                              size: sizingInformation.safeBlockHorizontal * 5,
                              color: AppColors.primary,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 1,
                            ),
                            Text(
                              'Location',
                              style: _klabelStyles,
                            ),
                          ],
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => Navigator.pushNamed(
                                context, FullMapScreen.id,
                                arguments: {
                                  'lat': double.parse(endLat),
                                  'lng': double.parse(endLong),
                                  'isHistory': false,
                                }),
                            child: Text(
                              startLat + ' ' + startLong,
                              textAlign: TextAlign.end,
                              style: _kValueStyles,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.query_builder,
                              size: sizingInformation.safeBlockHorizontal * 5,
                              color: AppColors.primary,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 1,
                            ),
                            Text(
                              'End Time',
                              style: _klabelStyles,
                            ),
                          ],
                        ),
                        Expanded(
                          child: Text(
                            endDateTime,
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.place,
                              size: sizingInformation.safeBlockHorizontal * 5,
                              color: AppColors.primary,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 1,
                            ),
                            Text(
                              'Location',
                              style: _klabelStyles,
                            ),
                          ],
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => Navigator.pushNamed(
                                context, FullMapScreen.id,
                                arguments: {
                                  'lat': double.parse(endLat),
                                  'lng': double.parse(endLong),
                                  'isHistory': false,
                                }),
                            child: Text(
                              endLat + ' ' + endLong,
                              textAlign: TextAlign.end,
                              style: _kValueStyles,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.near_me,
                              size: sizingInformation.safeBlockHorizontal * 5,
                              color: AppColors.primary,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 1,
                            ),
                            Text(
                              'Distance',
                              style: _klabelStyles,
                            ),
                          ],
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => Navigator.pushNamed(
                                context, FullMapScreen.id,
                                arguments: {
                                  'assetId': responseData['assetId'],
                                  'startTime': startDateTime,
                                  'endTime': endDateTime,
                                  'isHistory': true,
                                }),
                            child: Text(
                              '$distance KM',
                              textAlign: TextAlign.end,
                              style: _kValueStyles,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.speed,
                              size: sizingInformation.safeBlockHorizontal * 5,
                              color: AppColors.primary,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 1,
                            ),
                            Text(
                              'Max Speed',
                              style: _klabelStyles,
                            ),
                          ],
                        ),
                        Expanded(
                          child: Text(
                            '$maxSpeed KM/h',
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 2,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.timer,
                              size: sizingInformation.safeBlockHorizontal * 5,
                              color: AppColors.primary,
                            ),
                            SizedBox(
                              width: sizingInformation.safeBlockHorizontal * 1,
                            ),
                            Text(
                              'Duration',
                              style: _klabelStyles,
                            ),
                          ],
                        ),
                        Expanded(
                          child: Text(
                            duration,
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 5,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 5,
        ),
      ],
    );
  }
}
