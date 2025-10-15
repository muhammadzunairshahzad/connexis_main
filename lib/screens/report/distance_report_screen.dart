import 'package:connexistechnologies/partials/top_bar_partial.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/material.dart';

class DistanceReportScreen extends StatelessWidget {
  static const id = 'distance_report_screen';
  final dynamic responseData;

  DistanceReportScreen({required this.responseData});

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
                      for (var pool in responseData)
                        _poolContainer(
                          sizingInformation: sizingInformation,
                          title: pool['start_time'],
                          startDateTime: pool['start_time'],
                          startLocation: pool['start_latitude'].toString() +
                              ' ' +
                              pool['start_longitude'].toString(),
                          endDateTime: pool['end_time'],
                          endLocation: pool['end_latitude'].toString() +
                              ' ' +
                              pool['end_longitude'].toString(),
                          distance: pool['distance'].toString(),
                          travelTime: pool['duration'],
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
    required SizingInformation sizingInformation,
    required String title,
    required String startDateTime,
    required String startLocation,
    required String endDateTime,
    required String endLocation,
    required String distance,
    required String travelTime,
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
                          child: Text(
                            startLocation,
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
                          child: Text(
                            endLocation,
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
                          child: Text(
                            '$distance KM',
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
                              'Travel Time',
                              style: _klabelStyles,
                            ),
                          ],
                        ),
                        Expanded(
                          child: Text(
                            travelTime,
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
