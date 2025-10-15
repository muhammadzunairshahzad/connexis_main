import 'package:connexistechnologies/partials/top_bar_partial.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/material.dart';

class MovementReportScreen extends StatelessWidget {
  static const id = 'movement_report_screen';
  final dynamic responseData;

  MovementReportScreen({this.responseData});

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
                      WhiteContainerWidget(
                        sizingInformation: sizingInformation,
                        horizontalPadding: 0,
                        verticalPadding: 0,
                        child: Column(
                          children: [
                            ClipRRect(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical:
                                      sizingInformation.safeBlockHorizontal * 5,
                                  horizontal:
                                      sizingInformation.safeBlockHorizontal * 2,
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
                                  children: [
                                    Text(
                                      'Summary',
                                      style: TextStyle(
                                        fontFamily: 'CeraPro Regular',
                                        fontSize: sizingInformation
                                                .safeBlockHorizontal *
                                            3.7,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical:
                                    sizingInformation.safeBlockHorizontal * 2,
                                horizontal:
                                    sizingInformation.safeBlockHorizontal * 2,
                              ),
                              child: Column(
                                children: [
                                  _rowContainer(
                                    sizingInformation: sizingInformation,
                                    label: 'Total Movement Time',
                                    value: responseData['summary']
                                        ['total_movement_time'],
                                  ),
                                  _rowContainer(
                                    sizingInformation: sizingInformation,
                                    label: 'Total Stop Time',
                                    value: responseData['summary']
                                        ['total_stop_time'],
                                  ),
                                  _rowContainer(
                                    sizingInformation: sizingInformation,
                                    label: 'Total Idle Time',
                                    value: responseData['summary']
                                        ['total_idle_time'],
                                  ),
                                  _rowContainer(
                                    sizingInformation: sizingInformation,
                                    label: 'Total Distance',
                                    value: responseData['summary']
                                                ['total_distance']
                                            .toString() +
                                        ' KM',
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
                      for (var pool in responseData['report_data'])
                        _poolContainer(
                            sizingInformation: sizingInformation,
                            reportData: pool)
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

  _rowContainer(
      {required SizingInformation sizingInformation,
      required String label,
      required String value}) {
    TextStyle _klabelStyles = TextStyle(
      color: AppColors.black,
      fontFamily: 'CeraPro Regular',
      fontWeight: FontWeight.bold,
      fontSize: sizingInformation.safeBlockHorizontal * 3.7,
    );
    TextStyle _kValueStyles = TextStyle(
      fontFamily: 'CeraPro Regular',
      fontSize: sizingInformation.safeBlockHorizontal * 3.6,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.timer,
              size: sizingInformation.safeBlockHorizontal * 5,
              color: AppColors.primary,
            ),
            SizedBox(
              width: sizingInformation.safeBlockHorizontal * 2,
            ),
            Text(
              label,
              style: _klabelStyles,
            ),
          ],
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 1,
        ),
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: sizingInformation.safeBlockHorizontal * 7),
          child: Text(
            value,
            style: _kValueStyles,
          ),
        ),
        SizedBox(
          height: sizingInformation.safeBlockHorizontal * 3,
        ),
      ],
    );
  }

  _poolContainer(
      {required SizingInformation sizingInformation, dynamic reportData}) {
    return Column(
      children: [
        WhiteContainerWidget(
          sizingInformation: sizingInformation,
          // verticalPadding: 0,
          child: Row(
            children: [
              Text(
                reportData['journey_date'],
                style: TextStyle(
                  fontSize: sizingInformation.safeBlockHorizontal * 4,
                  fontFamily: 'CeraPro Bold',
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
        for (var subPool in reportData['pools'])
          _subPoolContainer(
            sizingInformation: sizingInformation,
            title: subPool['state'],
            startDateTime: subPool['start_time'],
            startLocation: subPool['start_lat'].toString() +
                ' ' +
                subPool['start_long'].toString(),
            endDateTime: subPool['end_time'],
            endLocation: subPool['end_lat'].toString() +
                ' ' +
                subPool['end_long'].toString(),
            distance: subPool['distance'].toString(),
            maxSpeed: subPool['max_speed'].toString(),
            duration: subPool['duration'].toString(),
          ),
      ],
    );
  }

  _subPoolContainer({
    required SizingInformation sizingInformation,
    required String title,
    required String startDateTime,
    required String startLocation,
    required String endDateTime,
    required String endLocation,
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
