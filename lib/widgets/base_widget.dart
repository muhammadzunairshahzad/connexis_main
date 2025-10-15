import 'package:flutter/material.dart';
import 'package:connexistechnologies/values/fonts.dart';
import 'package:connexistechnologies/utilities/core/enums.dart';
import 'package:connexistechnologies/utilities/core/ui.dart';

class BaseWidget extends StatelessWidget {
  final Widget Function(
      BuildContext context, SizingInformation sizingInformation) builder;

  const BaseWidget({Key? key, required this.builder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context);

    return LayoutBuilder(builder: (context, boxConstraints) {
      var _screenWidth = mediaQuery.size.width;
      var _screenHeight = mediaQuery.size.height;
      var _safeAreaHorizontal =
          mediaQuery.padding.left + mediaQuery.padding.left;
      var _safeAreaVertical =
          mediaQuery.padding.top + mediaQuery.padding.bottom;
      var _safeBlockHorizontal = (_screenWidth - _safeAreaHorizontal) / 100;
      var _safeBlockVertical = (_screenHeight - _safeAreaVertical) / 100;
      var fonts = Fonts(_safeBlockHorizontal);
      var sizingInformation = SizingInformation(
        orientation: mediaQuery.orientation,
        deviceScreenType: getDeviceType(mediaQuery),
        screenSize: mediaQuery.size,
        localWidgetSize:
            Size(boxConstraints.maxWidth, boxConstraints.maxHeight),
        mediaQuery: mediaQuery,
        screenWidth: _screenWidth,
        screenHeight: _screenHeight,
        blockSizeHorizontal: _screenWidth / 100,
        blockSizeVertical: _screenHeight / 100,
        safeAreaHorizontal: _safeAreaHorizontal,
        safeAreaVertical: _safeAreaVertical,
        safeBlockHorizontal: _safeBlockHorizontal,
        safeBlockVertical: _safeBlockVertical,
        fonts: fonts,
      );
      return builder(context, sizingInformation);
    });
  }
}

class SizingInformation {
  final Orientation orientation;
  final DeviceScreenType deviceScreenType;
  final Size screenSize;
  final Size localWidgetSize;
  final MediaQueryData mediaQuery;
  final double screenWidth;
  final double screenHeight;
  final double blockSizeHorizontal;
  final double blockSizeVertical;
  final double safeAreaHorizontal;
  final double safeAreaVertical;
  final double safeBlockHorizontal;
  final double safeBlockVertical;
  final Fonts fonts;

  SizingInformation({
    required this.orientation,
    required this.deviceScreenType,
    required this.screenSize,
    required this.localWidgetSize,
    required this.mediaQuery,
    required this.screenWidth,
    required this.screenHeight,
    required this.blockSizeHorizontal,
    required this.blockSizeVertical,
    required this.safeAreaHorizontal,
    required this.safeAreaVertical,
    required this.safeBlockHorizontal,
    required this.safeBlockVertical,
    required this.fonts,
  });

  @override
  String toString() {
    return 'Orientation:$orientation DeviceType:$deviceScreenType ScreenSize:$screenSize LocalWidgetSize:$localWidgetSize';
  }
}
