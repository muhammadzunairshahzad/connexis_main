class TrackerHistoryModel {
  int consumption;
  int distance;
  int avgSpeed;
  int maxSpeed;
  int alertCounts;
  dynamic stopsData;
  List<dynamic> pools;

  TrackerHistoryModel({
    required this.consumption,
    required this.distance,
    required this.avgSpeed,
    required this.maxSpeed,
    required this.alertCounts,
    required this.stopsData,
    required this.pools,
  });
}
