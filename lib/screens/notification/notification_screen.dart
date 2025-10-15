import 'package:connexistechnologies/models/notification_list_model.dart';
import 'package:connexistechnologies/models/notification_model.dart';
import 'package:connexistechnologies/partials/background_partial.dart';
import 'package:connexistechnologies/partials/header_partial.dart';
import 'package:connexistechnologies/screens/alertNotificationDetail/alert_notification_detail_screen.dart';
import 'package:connexistechnologies/services/notification_service.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:connexistechnologies/widgets/base_widget.dart';
import 'package:connexistechnologies/widgets/white_container.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  static const id = '/notification_screen';

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool generalPress = true;
  bool alertPress = false;
  final NotificationService _notificationService = NotificationService();
  final SecureStorage storage = SecureStorage();
  final ScrollController _generalScrollController = ScrollController();
  final ScrollController _alertScrollController = ScrollController();
  NotificationListModel _notificationListModel = NotificationListModel(
    read: [],
    unread: [],
  );

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _generalScrollController.dispose();
    _alertScrollController.dispose();
  }

  @override
  void initState() {
    super.initState();
    _fetchGeneralNotification();

    _generalScrollController.addListener(() {
      if (_generalScrollController.position.pixels ==
          _generalScrollController.position.maxScrollExtent) {
        if (_notificationListModel.nextPageURL != null &&
            _notificationListModel.nextPageURL != 'null') {
          _getMoreGeneralNotifications();
        }
      }
    });
    _alertScrollController.addListener(() {
      if (_alertScrollController.position.pixels ==
          _alertScrollController.position.maxScrollExtent) {
        if (_notificationListModel.nextPageURL != null &&
            _notificationListModel.nextPageURL != 'null') {
          _getMoreAlertNotifications();
        }
      }
    });
  }

  _fetchGeneralNotification() async {
    await storage.readStore('username');
    _notificationService
        .index()
        .then((NotificationListModel notificationModel) => {
              setState(() {
                _notificationListModel = notificationModel;
              }),
            });
  }

  _fetchAlertNotification() async {
    await storage.readStore('username');
    _notificationService
        .alert()
        .then((NotificationListModel notificationModel) => {
              setState(() {
                _notificationListModel = notificationModel;
              }),
            });
  }

  _getMoreGeneralNotifications() async {
    _notificationService
        .index(url: _notificationListModel.nextPageURL)
        .then((NotificationListModel notificationListModel) => {
              _notificationListModel.unread
                  ?.addAll(notificationListModel.unread!),
              _notificationListModel.read?.addAll(notificationListModel.read!),
              setState(() {
                _notificationListModel.nextPageURL =
                    notificationListModel.nextPageURL;
              }),
            });
  }

  _getMoreAlertNotifications() async {
    _notificationService
        .alert(url: _notificationListModel.nextPageURL)
        .then((NotificationListModel notificationListModel) => {
              _notificationListModel.unread
                  ?.addAll(notificationListModel.unread!),
              _notificationListModel.read?.addAll(notificationListModel.read!),
              setState(() {
                _notificationListModel.nextPageURL =
                    notificationListModel.nextPageURL;
              }),
            });
  }

  /*_seen(id) async {
    _notificationService.seen(id: id).then((bool status) {
      var found = _notificationListModel.unread.where((element) => element.id == id).first;
      _notificationListModel.unread.remove(found);
      _notificationListModel.read.add(found);
      setState(() {});
    });
  }*/

  @override
  Widget build(BuildContext context) {
    _notificationService.context = context;
    return BaseWidget(builder: (context, SizingInformation sizingInformation) {
      return WillPopScope(
        // ignore: missing_return
        onWillPop: () async {
          if (generalPress == true) {
            if (_generalScrollController.offset > 10) {
              _generalScrollController.animateTo(0.0,
                  duration: Duration(seconds: 1), curve: Curves.easeIn);
            } else if (_generalScrollController.offset == 0) {
              Navigator.pop(context);
            }
          } else {
            if (_alertScrollController.offset > 10) {
              _alertScrollController.animateTo(0.0,
                  duration: Duration(seconds: 1), curve: Curves.easeIn);
            } else if (_alertScrollController.offset == 0) {
              Navigator.pop(context);
            }
          }
          return false;
        },
        child: Scaffold(
          backgroundColor: AppColors.primary,
          body: SafeArea(
            child: Stack(
              children: [
                BackgroundPartial(
                  sizingInformation: sizingInformation,
                  topBarHeight: 35,
                ),
                Column(
                  children: [
                    HeaderPartial(
                      sizingInformation: sizingInformation,
                      addNavigation: false,
                      addBottomPadding: true,
                      isNotificationButtonActive: false,
                    ),
                    _bodyContainer(sizingInformation),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _bodyContainer(SizingInformation sizingInformation) {
    return Expanded(
      child: SingleChildScrollView(
        controller:
            generalPress ? _generalScrollController : _alertScrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _screenTitle(sizingInformation),
            _bodyContent(sizingInformation),
          ],
        ),
      ),
    );
  }

  Widget _bodyContent(SizingInformation sizingInformation) {
    return Container(
      color: AppColors.dullWhite,
      child: Column(
        children: [
          if (_notificationListModel.unread?.length == 0 &&
              _notificationListModel.read?.length == 0)
            _notificationTitle(sizingInformation, 'No notification'),
          if (_notificationListModel.unread!.length > 0)
            _unreadNotifications(sizingInformation),
          if (_notificationListModel.read!.length > 0)
            _readNotifications(sizingInformation),
        ],
      ),
    );
  }

  Widget _screenTitle(SizingInformation sizingInformation) {
    return WhiteContainerWidget(
      sizingInformation: sizingInformation,
      verticalPadding: 2,
      verticalMargin: 0,
      horizontalPadding: 2,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  generalPress = true;
                  alertPress = false;
                  _fetchGeneralNotification();
                });
              },
              child: Container(
                padding:
                    EdgeInsets.all(sizingInformation.safeBlockHorizontal * 4),
                alignment: Alignment.center,
                decoration: generalPress
                    ? BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.all(Radius.circular(
                            sizingInformation.safeBlockHorizontal * 1.5)),
                      )
                    : BoxDecoration(color: AppColors.white),
                child: Text(
                  "General",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                          generalPress ? FontWeight.bold : FontWeight.normal,
                      color: generalPress ? AppColors.white : AppColors.black),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  alertPress = true;
                  generalPress = false;
                  _fetchAlertNotification();
                });
              },
              child: Container(
                padding:
                    EdgeInsets.all(sizingInformation.safeBlockHorizontal * 4),
                alignment: Alignment.center,
                decoration: alertPress
                    ? BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.all(Radius.circular(
                            sizingInformation.safeBlockHorizontal * 1.5)),
                      )
                    : BoxDecoration(color: AppColors.white),
                child: Text(
                  "Alert",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                          alertPress ? FontWeight.bold : FontWeight.normal,
                      color: alertPress ? AppColors.white : AppColors.black),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _notificationTitle(SizingInformation sizingInformation, String title) {
    return Row(
      children: [
        Expanded(
          child: new Container(
            margin: const EdgeInsets.only(left: 10.0, right: 20.0),
            child: Divider(
              color: AppColors.info,
              height: 36,
            ),
          ),
        ),
        Text(
          title,
          style: TextStyle(
            color: AppColors.info,
            fontSize: sizingInformation.fonts.eleven,
          ),
        ),
        Expanded(
          child: new Container(
              margin: const EdgeInsets.only(left: 20.0, right: 10.0),
              child: Divider(
                color: AppColors.info,
                height: 36,
              )),
        ),
      ],
    );
  }

  Widget _unreadNotifications(SizingInformation sizingInformation) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: sizingInformation.safeBlockHorizontal * 5),
      child: Column(
        children: [
          _notificationTitle(sizingInformation, 'Unread Notifications'),
          WhiteContainerWidget(
            sizingInformation: sizingInformation,
            horizontalPadding: sizingInformation.safeBlockHorizontal * 1,
            verticalPadding: sizingInformation.safeBlockHorizontal * 1,
            child: Column(
              children: [
                for (NotificationModel notification
                    in _notificationListModel.unread!)
                  GestureDetector(
                    onTap: () => {
                      // _seen(notification.id),
                      Navigator.pushNamed(
                        context,
                        AlertNotificationDetailScreen.id,
                        arguments: notification.id,
                      )
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: '',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: sizingInformation.fonts.twelve,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'CeraPro Regular',
                              height:
                                  sizingInformation.safeBlockHorizontal * 0.35,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: notification.message,
                                style: TextStyle(
                                  color: AppColors.info,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (notification !=
                            _notificationListModel.unread?[
                                _notificationListModel.unread!.length - 1])
                          Divider(
                            color: AppColors.dullBlack,
                            height: 36,
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _readNotifications(SizingInformation sizingInformation) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: sizingInformation.safeBlockHorizontal * 5),
      child: Column(
        children: [
          _notificationTitle(sizingInformation, 'Read Notifications'),
          WhiteContainerWidget(
            sizingInformation: sizingInformation,
            horizontalPadding: sizingInformation.safeBlockHorizontal * 1,
            verticalPadding: sizingInformation.safeBlockHorizontal * 1,
            child: Column(
              children: [
                for (NotificationModel notification
                    in _notificationListModel.read!)
                  notificationSplitting(
                      model: notification, sizingInformation: sizingInformation)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget notificationSplitting(
      {required NotificationModel model,
      required SizingInformation sizingInformation}) {
    print(model.message);
    var splitMessage = model.message.split(" ");
    String vehicleName = splitMessage[0] + splitMessage[1];
    String vehicleNo = splitMessage[2];
    var joinList = splitMessage.sublist(3);
    var remainingMessage = joinList.join(" ");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: '',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: sizingInformation.fonts.twelve,
              fontWeight: FontWeight.bold,
              fontFamily: 'CeraPro Regular',
              height: sizingInformation.safeBlockHorizontal * 0.35,
            ),
            children: <TextSpan>[
              TextSpan(
                text: vehicleName + ' ',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: sizingInformation.fonts.twelve,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'CeraPro Regular',
                  height: sizingInformation.safeBlockHorizontal * 0.35,
                ),
              ),
              TextSpan(
                text: vehicleNo + ' ',
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: sizingInformation.fonts.twelve,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'CeraPro Regular',
                  height: sizingInformation.safeBlockHorizontal * 0.35,
                ),
              ),
              TextSpan(
                text: remainingMessage,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: sizingInformation.fonts.twelve,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'CeraPro Regular',
                  height: sizingInformation.safeBlockHorizontal * 0.35,
                ),
              ),
            ],
          ),
        ),
        if (model !=
            _notificationListModel
                .read?[_notificationListModel.read!.length - 1])
          Divider(
            color: AppColors.dullBlack,
            height: 36,
          ),
      ],
    );
  }
}
