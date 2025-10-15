import 'package:connexistechnologies/partials/top_bar_partial.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/material.dart';

class VehicleFuelReportScreen extends StatelessWidget {
  static const id = '/vehicle_fuel_report_screen';
  final dynamic responseData;

  VehicleFuelReportScreen({@required this.responseData});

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
                        _poolContainer(
                          sizingInformation: sizingInformation,
                          title: 'Summary',
                          openingTank: responseData['total_of_fuel_data']
                              ['tank_opening'],
                          closingTank: responseData['total_of_fuel_data']
                              ['tank_closing'],
                          consumption: responseData['total_of_fuel_data']
                              ['consumption'],
                          mileage: responseData['total_of_fuel_data']
                                  ['distance']
                              .toString(),
                          average: responseData['total_of_fuel_data']
                              ['average'],
                          systemFilling: responseData['total_of_fuel_data']
                              ['system_filling'],
                          customerFilling: responseData['total_of_fuel_data']
                              ['customer_filling'],
                          difference: responseData['total_of_fuel_data']
                              ['difference'],
                          pouring: responseData['total_of_fuel_data']
                              ['pouring'],
                          runningHours: responseData['total_of_fuel_data']
                              ['running_hours'],
                        ),
                        for (var pool in responseData['report_data']['pools'])
                          _poolContainer(
                            sizingInformation: sizingInformation,
                            title: pool['date_time'],
                            openingTank: pool['tank_opening'],
                            closingTank: pool['tank_closing'],
                            consumption: pool['consumption'],
                            mileage: pool['distance'].toString(),
                            average: pool['average'],
                            systemFilling: pool['system_filling'],
                            customerFilling: pool['customer_filling'],
                            difference: pool['difference'],
                            pouring: pool['pouring'],
                            runningHours: pool['running_hours'],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  _poolContainer({
    required SizingInformation sizingInformation,
    required String title,
    required dynamic openingTank,
    required dynamic closingTank,
    required dynamic consumption,
    required String mileage,
    required dynamic average,
    required dynamic systemFilling,
    required dynamic customerFilling,
    required dynamic difference,
    required dynamic pouring,
    required dynamic runningHours,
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
                    children: [
                      Icon(
                        Icons.assignment_outlined,
                        color: AppColors.primary,
                        size: sizingInformation.safeBlockHorizontal * 7,
                      ),
                      SizedBox(
                        width: sizingInformation.safeBlockHorizontal * 2,
                      ),
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: 'CeraPro Regular',
                          fontSize: sizingInformation.safeBlockHorizontal * 3.7,
                          fontWeight: FontWeight.bold,
                        ),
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
                        Text(
                          'Opening Tank',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            openingTank.toString(),
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Closing Tank',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            closingTank.toString(),
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Consumption',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            consumption.toString(),
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Mileage',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            mileage,
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Average',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            average.toString(),
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'System Filling',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            systemFilling.toString(),
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Customer Filling',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            customerFilling.toString(),
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Difference',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            difference.toString(),
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Pouring',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            pouring.toString(),
                            textAlign: TextAlign.end,
                            style: _kValueStyles,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: sizingInformation.safeBlockHorizontal * 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Running Hours',
                          style: _klabelStyles,
                        ),
                        Expanded(
                          child: Text(
                            runningHours.toString(),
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
