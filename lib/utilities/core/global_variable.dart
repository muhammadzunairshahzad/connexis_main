import 'package:flutter/cupertino.dart';

/// Global variables
/// * [GlobalKey<NavigatorState>]
class GlobalVariable {
  /// This global key is used in material app for navigation through firebase notifications.
  /// [navState] usage can be found in [notification_notifier.dart] file.
  static final GlobalKey<NavigatorState> navState = GlobalKey<NavigatorState>();
  static final String socket = "https://websocket.connexis.tech:3000";
  static final String socketChannel = "liveTrackMobile";
  static final String socketChannelReceiver = "liveTrack";
}
