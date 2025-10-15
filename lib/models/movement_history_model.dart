class MovementHistoryModel {
  String? state;
  String? startDateTime;
  double? startLat;
  double? startLng;
  String? startAddress;
  String? endDateTime;
  double? endLat;
  double? endLng;
  String? endAddress;

  MovementHistoryModel({
    this.state,
    this.startDateTime,
    this.startLat,
    this.startLng,
    this.startAddress,
    this.endDateTime,
    this.endLat,
    this.endLng,
    this.endAddress,
  });
}
