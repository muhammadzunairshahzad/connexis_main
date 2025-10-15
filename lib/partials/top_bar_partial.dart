import 'package:connexistechnologies/screens/home/home_screen.dart';
import 'package:connexistechnologies/screens/notification/notification_screen.dart';
import 'package:connexistechnologies/services/notification_service.dart';
import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:connexistechnologies/utilities/core/user_helper.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

class TopBarPartial extends StatefulWidget {
  final SizingInformation sizingInformation;
  final isNotificationButtonActive;

  TopBarPartial(
      {required this.sizingInformation,
      this.isNotificationButtonActive = true});

  @override
  _TopBarPartialState createState() => _TopBarPartialState();
}

class _TopBarPartialState extends State<TopBarPartial> {
  String username = '';
  String greeting = '';
  NotificationService _notificationService = NotificationService();
  int _unreadNotificationCount = 0;
  String timeZoneName = "";
  getTimeZoneId() async {
    try {
      final String timeZone = await FlutterTimezone.getLocalTimezone();
      print('Device TimeZone: $timeZone');
      setState(() {
        timeZoneName = timeZone;
      }); // e.g., Asia/Karachi, Asia/Kolkata, America/New_York
    } catch (e) {
      print('Failed to get time zone: $e');
      setState(() {
        timeZoneName = "UTC";
      }); // fallback
    }
  }

  @override
  void initState() {
    greeting = Helper.makeGreeting();
    _getUsername();
    getTimeZoneId();
    super.initState();
    _fetchNotifications();
  }

  Future<void> _getUsername() async {
    final name = await UserHelper.username();
    setState(() {
      username = name;
    });
  }

  Future<void>? _fetchNotifications() {
    _notificationService.unreadCount().then((int count) {
      setState(() {
        _unreadNotificationCount = count;
      });
    });
    return null;
  }

  @override
  Widget build(BuildContext context) {
    _notificationService.context = context;
    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.only(
        top: widget.sizingInformation.safeBlockHorizontal * 2,
        left: widget.sizingInformation.safeBlockHorizontal * 2,
        right: widget.sizingInformation.safeBlockHorizontal * 3,
        bottom: widget.sizingInformation.safeBlockHorizontal * 4,
      ),
      height: widget.sizingInformation.safeBlockHorizontal * 22,
      width: widget.sizingInformation.safeBlockHorizontal * 100,
      alignment: Alignment.topCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 5.0),
            alignment: Alignment.center,
            width: widget.sizingInformation.safeBlockHorizontal * 10,
            child: GestureDetector(
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, HomeScreen.id, (route) => false);
                },
                child: Image.asset(
                  AssetValues.iconLogo,
                  fit: BoxFit.fill,
                  width: widget.sizingInformation.safeBlockHorizontal * 10,
                )),
          ),
          Container(
            width: widget.sizingInformation.safeBlockHorizontal * 70,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  ' Hi $username',
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: 'CeraPro Regular',
                    fontWeight: FontWeight.bold,
                    fontSize: widget.sizingInformation.fonts.fourteen,
                  ),
                ),
                Text(
                  greeting,
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: 'CeraPro Light',
                    fontWeight: FontWeight.bold,
                    fontSize: widget.sizingInformation.fonts.twelve,
                  ),
                ),
                Text(
                  timeZoneName,
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: 'CeraPro Light',
                    fontWeight: FontWeight.normal,
                    fontSize: widget.sizingInformation.fonts.six,
                  ),
                ),
              ],
            ),
          ),
          Container(
            alignment: Alignment.topRight,
            width: widget.sizingInformation.safeBlockHorizontal * 8,
            child: GestureDetector(
              onTap: () {
                if (widget.isNotificationButtonActive) {
                  Navigator.pushNamed(
                    context,
                    NotificationScreen.id,
                  );
                }
              },
              child: Stack(
                children: [
                  Container(
                    margin: EdgeInsets.only(
                      top: widget.sizingInformation.safeBlockHorizontal * 0.3,
                      bottom: widget.sizingInformation.safeBlockHorizontal * 2,
                    ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromARGB(100, 255, 255, 255),
                    ),
                    child: Icon(
                      Icons.notifications_outlined,
                      size: widget.sizingInformation.safeBlockHorizontal * 6,
                      color: AppColors.white,
                    ),
                  ),
                  if (_unreadNotificationCount > 0)
                    Positioned(
                      top: widget.sizingInformation.safeBlockHorizontal * 2,
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.all(
                          widget.sizingInformation.safeBlockHorizontal * 1,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.orange,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        constraints: BoxConstraints(
                          minWidth: 12,
                          minHeight: 12,
                        ),
                        child: new Text(
                          _unreadNotificationCount > 99
                              ? '99+'
                              : _unreadNotificationCount.toString(),
                          style: new TextStyle(
                            color: Colors.white,
                            fontSize: widget.sizingInformation.fonts.six,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
