import 'package:connexistechnologies/models/asset.model.dart';
import 'package:connexistechnologies/models/notification_model.dart';

import 'latest.location.model.dart';

class AlertNotificationDetailModel {
  final AssetModel? assetModel;
  final NotificationModel? notificationModel;
  final LatestLocationModel? latestLocationModel;

  AlertNotificationDetailModel(
      {this.assetModel, this.notificationModel, this.latestLocationModel});

  factory AlertNotificationDetailModel.fromDynamicData(dynamic data) {
    return AlertNotificationDetailModel(
        assetModel: AssetModel.fromDynamicData(data),
        notificationModel: NotificationModel.fromDynamicData(data),
        latestLocationModel: LatestLocationModel.fromDynamicData(data));
  }
}
