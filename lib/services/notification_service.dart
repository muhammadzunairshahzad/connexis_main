import 'package:connexistechnologies/models/notification_list_model.dart';
import 'package:connexistechnologies/models/notification_model.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/services/base_service.dart';

class NotificationService extends BaseService {
  Future<NotificationListModel> index({url}) async {
    this.method = 'get';
    if (url != null) {
      this.requestUrl = url;
    }
    ResponseModel _responseModel =
        await this.request(url != null ? "" : 'notification_general_list');
    NotificationListModel _notificationListModel =
        NotificationListModel(read: [], unread: []);
    if (_responseModel.status == 200) {
      List<NotificationModel> readList = [];
      List<NotificationModel> unreadList = [];
      for (var notification in _responseModel.body['read']) {
        readList.add(NotificationModel(
            id: notification['id'], message: notification['message']));
      }
      for (var notification in _responseModel.body['unread']) {
        unreadList.add(NotificationModel(
            id: notification['id'], message: notification['message']));
      }

      _notificationListModel = NotificationListModel(
        read: readList,
        unread: unreadList,
        nextPageURL: _responseModel.body['next_page_url'],
      );
    }

    return _notificationListModel;
  }

  Future<NotificationListModel> alert({url}) async {
    this.method = 'get';
    if (url != null) {
      this.requestUrl = url;
    }
    ResponseModel _responseModel =
        await this.request(url != null ? "" : 'notification_alert_list');
    NotificationListModel _notificationListModel =
        NotificationListModel(read: [], unread: []);
    if (_responseModel.status == 200) {
      List<NotificationModel> readList = [];
      List<NotificationModel> unreadList = [];
      for (var notification in _responseModel.body['read']) {
        readList.add(NotificationModel(
            id: notification['id'], message: notification['message']));
      }
      for (var notification in _responseModel.body['unread']) {
        unreadList.add(NotificationModel(
            id: notification['id'], message: notification['message']));
      }

      _notificationListModel = NotificationListModel(
        read: readList,
        unread: unreadList,
        nextPageURL: _responseModel.body['next_page_url'],
      );
    }

    return _notificationListModel;
  }

  Future<bool> seen({id}) async {
    this.method = 'post';

    this.requestUrl =
        this.generateUrl('notification_seen') + '/' + id.toString();
    ResponseModel _responseModel = await this.request(requestUrl, loader: true);
    bool status = false;
    if (_responseModel.status == 200) {
      status = true;
    }

    return status;
  }

  Future<int> unreadCount() async {
    this.method = 'get';
    ResponseModel _responseModel =
        await this.request('notification_unread_count', loader: false);
    int count = 0;
    if (_responseModel.status == 200) {
      count = _responseModel.body;
    }

    return count;
  }

  Future<dynamic> alertDetail(int alertId) async {
    dynamic body;
    this.method = 'get';
    String customUrl =
        '${generateUrl('alert_notification')}/${alertId.toString()}';
    // this.requestUrl =
    //     this.generateUrl('alert_notification') + '/' + alertId.toString();
    ResponseModel _responseModel =
        await this.request("", customUrl: customUrl, loader: false);
    if (_responseModel.status == 200) {
      body = _responseModel.body;
    }

    return body;
  }
}
