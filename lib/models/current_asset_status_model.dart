import 'package:connexistechnologies/models/latest.location.model.dart';

class CurrentAssetStatusModel {
  num? distance;
  num? consumption;
  String? date;
  String? time;
  num? systemFilling;
  num? pouring;
  String? speedFormat;
  String? address;
  LatestLocationModel? latestLocationModel;
  List<CurrentAssetStatusModel>? list;

  CurrentAssetStatusModel(
      {this.distance,
      this.consumption,
      this.date,
      this.time,
      this.pouring,
      this.systemFilling,
      this.latestLocationModel,
      this.list});

  factory CurrentAssetStatusModel.fromDynamicData(dynamic data) {
    return CurrentAssetStatusModel(
        distance: data['distance'] ?? null,
        consumption: data['consumption'] ?? 0,
        date: data['date'] ?? null,
        time: data['time'] ?? null,
        systemFilling: data['systemFilling'] ?? null,
        pouring: data['pouring'] ?? null,
        latestLocationModel: LatestLocationModel.fromDynamicData(data));
  }

  factory CurrentAssetStatusModel.fromDynamicDataList(
      List<dynamic> parsedJson) {
    List<CurrentAssetStatusModel> list = [];
    list = parsedJson
        .map((i) => CurrentAssetStatusModel.fromDynamicData(i))
        .toList();

    return new CurrentAssetStatusModel(list: list);
  }
}
