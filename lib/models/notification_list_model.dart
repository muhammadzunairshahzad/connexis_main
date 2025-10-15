import 'package:connexistechnologies/models/notification_model.dart';

class NotificationListModel {
  List<NotificationModel>? read;
  List<NotificationModel>? unread;
  String? nextPageURL;

  NotificationListModel({this.read, this.unread, this.nextPageURL});
}
