import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/custom_fixed_width_button.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/material.dart';

class AssetListTile extends StatefulWidget {
  final SizingInformation sizingInformation;
  final String date;
  final String time;
  final String assetSource;
  final String plateNo;
  final num speed;
  final String address;
  final VoidCallback onPressedDetail;
  final VoidCallback onPressedReport;

  AssetListTile({
    required this.sizingInformation,
    required this.date,
    required this.time,
    required this.assetSource,
    required this.plateNo,
    required this.speed,
    required this.address,
    required this.onPressedDetail,
    required this.onPressedReport,
  });

  @override
  _AssetListTileState createState() => _AssetListTileState();
}

class _AssetListTileState extends State<AssetListTile> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: widget.sizingInformation.safeBlockVertical * 1,
      ),
      child: WhiteContainerWidget(
        sizingInformation: widget.sizingInformation,
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(
                  widget.sizingInformation.safeBlockHorizontal * 2),
              width: widget.sizingInformation.safeBlockHorizontal * 26,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.date,
                    style: TextStyle(
                        fontSize:
                            widget.sizingInformation.safeBlockHorizontal * 3,
                        fontFamily: 'CeraPro Regular',
                        color: AppColors.black),
                  ),
                  SizedBox(
                    height: widget.sizingInformation.safeBlockVertical * 1,
                  ),
                  Text(
                    widget.time,
                    style: TextStyle(
                      fontSize:
                          widget.sizingInformation.safeBlockHorizontal * 3,
                      fontFamily: 'CeraPro Regular',
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(
                    height: widget.sizingInformation.safeBlockVertical * 2,
                  ),
                  Image.asset(
                    widget.assetSource,
                    height: ((widget.sizingInformation.safeBlockVertical * 30) /
                            100) *
                        15,
                    fit: BoxFit.fill,
                  ),
                ],
              ),
            ),
            Container(
              child: Flexible(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.plateNo} | ${widget.speed}KM/H',
                      maxLines: 1,
                      overflow: TextOverflow.visible,
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize:
                            widget.sizingInformation.safeBlockHorizontal * 3.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      height: widget.sizingInformation.safeBlockVertical * 1,
                    ),
                    Text(
                      widget.address,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.info,
                        fontFamily: 'CeraPro Regular',
                        fontSize:
                            widget.sizingInformation.safeBlockHorizontal * 3,
                      ),
                    ),
                    SizedBox(
                      height: widget.sizingInformation.safeBlockHorizontal * 3,
                    ),
                    Row(
                      children: [
                        CustomFixWidthButton(
                          sizingInformation: widget.sizingInformation,
                          width:
                              widget.sizingInformation.safeBlockHorizontal * 25,
                          text: 'Reports',
                          textColor: AppColors.white,
                          bgColor: AppColors.primary,
                          onPressed: widget.onPressedReport,
                        ),
                        SizedBox(
                          width:
                              widget.sizingInformation.safeBlockHorizontal * 2,
                        ),
                        CustomFixWidthButton(
                          sizingInformation: widget.sizingInformation,
                          width:
                              widget.sizingInformation.safeBlockHorizontal * 25,
                          text: 'Detail',
                          textColor: AppColors.blackShade100,
                          bgColor: AppColors.silver,
                          onPressed: widget.onPressedDetail,
                        ),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
