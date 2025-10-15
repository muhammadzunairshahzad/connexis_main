class NotificationModel {
  final int? id;
  final String message;

  NotificationModel({this.id, required this.message});

  factory NotificationModel.fromDynamicData(dynamic data) {
    return NotificationModel(
        id: data['id'] ?? null, message: data['message'] ?? null);
  }
}
