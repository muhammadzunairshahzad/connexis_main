import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';

import 'home_bar_widget.dart';

class HomeBarContainerWidget extends StatefulWidget {
  SizingInformation sizingInformation;
  bool weekOneLoaded;
  num weekOneValue;
  String? weekOneBarLabel;
  String weekOneBottomLabel;
  String? weekOneBottomLabelInfo1;
  String? weekOneBottomLabelInfo2;

  bool weekTwoLoaded;
  num weekTwoValue;
  String? weekTwoBarLabel;
  String weekTwoBottomLabel;
  String? weekTwoBottomLabelInfo1;
  String? weekTwoBottomLabelInfo2;

  bool weekThreeLoaded;
  num weekThreeValue;
  String? weekThreeBarLabel;
  String weekThreeBottomLabel;
  String? weekThreeBottomLabelInfo1;
  String? weekThreeBottomLabelInfo2;

  bool weekFourLoaded;
  num weekFourValue;
  String? weekFourBarLabel;
  String weekFourBottomLabel;
  String? weekFourBottomLabelInfo1;
  String? weekFourBottomLabelInfo2;

  num weekTotalValue;
  String? weekTotalBarLabel;
  String weekTotalBottomLabel;
  String? weekTotalBottomLabelInfo1;
  String? weekTotalBottomLabelInfo2;
  Color highlightColor;
  bool isAvg;

  HomeBarContainerWidget({
    required this.sizingInformation,
    required this.highlightColor,
    this.weekOneLoaded = false,
    this.weekOneValue = 0,
    required this.weekOneBottomLabel,
    this.weekOneBarLabel,
    this.weekOneBottomLabelInfo1,
    this.weekOneBottomLabelInfo2,
    this.weekTwoLoaded = false,
    this.weekTwoValue = 0,
    required this.weekTwoBottomLabel,
    this.weekTwoBarLabel,
    this.weekTwoBottomLabelInfo1,
    this.weekTwoBottomLabelInfo2,
    this.weekThreeLoaded = false,
    this.weekThreeValue = 0,
    required this.weekThreeBottomLabel,
    this.weekThreeBarLabel,
    this.weekThreeBottomLabelInfo1,
    this.weekThreeBottomLabelInfo2,
    this.weekFourLoaded = false,
    this.weekFourValue = 0,
    required this.weekFourBottomLabel,
    this.weekFourBarLabel,
    this.weekFourBottomLabelInfo1,
    this.weekFourBottomLabelInfo2,
    this.weekTotalValue = 0,
    required this.weekTotalBottomLabel,
    this.weekTotalBarLabel,
    this.weekTotalBottomLabelInfo1,
    this.weekTotalBottomLabelInfo2,
    this.isAvg = false,
  });

  @override
  _HomeBarContainerWidgetState createState() => _HomeBarContainerWidgetState();
}

class _HomeBarContainerWidgetState extends State<HomeBarContainerWidget> {
  @override
  Widget build(BuildContext context) {
    Color barOneColor = AppColors.info2;
    Color barTwoColor = AppColors.info2;
    Color barThreeColor = AppColors.info2;
    Color barFourColor = AppColors.info2;
    late num highestValue;
    if (widget.weekOneValue >= widget.weekTwoValue &&
        widget.weekOneValue >= widget.weekThreeValue &&
        widget.weekOneValue >= widget.weekFourValue) {
      barOneColor = widget.highlightColor;
      highestValue = widget.weekOneValue;
    } else if (widget.weekTwoValue >= widget.weekOneValue &&
        widget.weekTwoValue >= widget.weekThreeValue &&
        widget.weekTwoValue >= widget.weekFourValue) {
      barTwoColor = widget.highlightColor;
      highestValue = widget.weekTwoValue;
    } else if (widget.weekThreeValue >= widget.weekOneValue &&
        widget.weekThreeValue >= widget.weekTwoValue &&
        widget.weekThreeValue >= widget.weekFourValue) {
      barThreeColor = widget.highlightColor;
      highestValue = widget.weekThreeValue;
    } else if (widget.weekFourValue >= widget.weekOneValue &&
        widget.weekFourValue >= widget.weekTwoValue &&
        widget.weekFourValue >= widget.weekThreeValue) {
      barFourColor = widget.highlightColor;
      highestValue = widget.weekFourValue;
    }
    // to avoid 0/0 error
    if (highestValue == 0) {
      highestValue = 1;
    }

    if (widget.weekOneLoaded &&
        widget.weekTwoLoaded &&
        widget.weekThreeLoaded &&
        widget.weekFourLoaded) {
      if (widget.isAvg) {
        widget.weekTotalValue = ((widget.weekOneValue +
                    widget.weekTwoValue +
                    widget.weekThreeValue +
                    widget.weekFourValue) /
                4)
            .ceil();
      } else {
        widget.weekTotalValue = (widget.weekOneValue +
                widget.weekTwoValue +
                widget.weekThreeValue +
                widget.weekFourValue)
            .ceil();
        widget.weekTotalBarLabel =
            (widget.weekTotalValue / 28).toStringAsFixed(2) + ' avg/day';
      }
    }
    if (widget.weekTotalValue > highestValue) {
      highestValue = widget.weekTotalValue;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (widget.weekOneLoaded)
          HomeBarWidget(
            sizingInformation: widget.sizingInformation,
            bgColor: barOneColor,
            barHeight: (widget.weekOneValue / highestValue) * 100,
            value: widget.weekOneValue,
            barLabel: widget.weekOneBarLabel ?? "",
            bottomlabel: widget.weekOneBottomLabel,
            bottomInfoLabel1: widget.weekOneBottomLabelInfo1 ?? "",
            bottomInfoLabel2: widget.weekOneBottomLabelInfo2 ?? "",
          ),
        SizedBox(
          width: widget.sizingInformation.safeBlockHorizontal * 2,
        ),
        if (widget.weekTwoLoaded)
          HomeBarWidget(
            sizingInformation: widget.sizingInformation,
            bgColor: barTwoColor,
            barHeight: (widget.weekTwoValue / highestValue) * 100,
            value: widget.weekTwoValue,
            barLabel: widget.weekTwoBarLabel ?? "",
            bottomlabel: widget.weekTwoBottomLabel,
            bottomInfoLabel1: widget.weekTwoBottomLabelInfo1 ?? "",
            bottomInfoLabel2: widget.weekTwoBottomLabelInfo2 ?? "",
          ),
        SizedBox(
          width: widget.sizingInformation.safeBlockHorizontal * 2,
        ),
        if (widget.weekThreeLoaded)
          HomeBarWidget(
            sizingInformation: widget.sizingInformation,
            bgColor: barThreeColor,
            barHeight: (widget.weekThreeValue / highestValue) * 100,
            value: widget.weekThreeValue,
            barLabel: widget.weekThreeBarLabel ?? "",
            bottomlabel: widget.weekThreeBottomLabel,
            bottomInfoLabel1: widget.weekThreeBottomLabelInfo1 ?? "",
            bottomInfoLabel2: widget.weekThreeBottomLabelInfo2 ?? "",
          ),
        SizedBox(
          width: widget.sizingInformation.safeBlockHorizontal * 2,
        ),
        if (widget.weekFourLoaded)
          HomeBarWidget(
            sizingInformation: widget.sizingInformation,
            bgColor: barFourColor,
            barHeight: (widget.weekFourValue / highestValue) * 100,
            value: widget.weekFourValue,
            barLabel: widget.weekFourBarLabel ?? "",
            bottomlabel: widget.weekFourBottomLabel,
            bottomInfoLabel1: widget.weekFourBottomLabelInfo1 ?? "",
            bottomInfoLabel2: widget.weekFourBottomLabelInfo2 ?? "",
          ),
        SizedBox(
          width: widget.sizingInformation.safeBlockHorizontal * 2,
        ),
        if (widget.weekOneLoaded ||
            widget.weekTwoLoaded ||
            widget.weekThreeLoaded ||
            widget.weekFourLoaded)
          HomeBarWidget(
            sizingInformation: widget.sizingInformation,
            bgColor: AppColors.info2,
            barHeight: (widget.weekTotalValue / highestValue) * 100,
            value: widget.weekTotalValue,
            barLabel: widget.weekTotalBarLabel ?? "",
            bottomlabel: widget.weekTotalBottomLabel,
            bottomInfoLabel1: widget.weekTotalBottomLabelInfo1 ?? "",
            bottomInfoLabel2: widget.weekTotalBottomLabelInfo2 ?? "",
          ),
      ],
    );
  }
}
