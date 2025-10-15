import 'asset.model.dart';

class LatestLocationModel {
  AssetModel? asset;
  num? speed;
  String? speedFormat;
  double? latitude;
  double? longitude;
  String? formattedAddress;
  String? status;
  String? receivingDateTime;
  num? odoReading;
  num? temperature;
  String? door;
  num? fuel;
  String? date;
  String? time;
  List<dynamic>? trackerIO;

  LatestLocationModel(
      {this.asset,
      this.speed,
      this.speedFormat,
      this.latitude,
      this.longitude,
      this.formattedAddress,
      this.status,
      this.receivingDateTime,
      this.odoReading,
      this.temperature,
      this.door,
      this.fuel,
      this.date,
      this.time,
      this.trackerIO});

  factory LatestLocationModel.fromDynamicData(dynamic data) {
    return LatestLocationModel(
      asset: AssetModel.fromDynamicData(data),
      speed: data['speed'] ?? null,
      speedFormat: data['speedFormat'] ?? null,
      latitude: data['latitude'] ?? null,
      longitude: data['longitude'] ?? null,
      formattedAddress: data['formattedAddress'] != null
          ? data['formattedAddress']
          : data['formatted_address'] ?? null,
      status: data['status'] ?? null,
      door: data['door'] ?? null,
      receivingDateTime: data['receivingDateTime'] != null
          ? data['receivingDateTime']
          : data['receiving_date_time'] ?? null,
      odoReading: data['odoReading'] ?? null,
      temperature: data['temperature'] ?? null,
      fuel: data['fuel'] ?? null,
      date: data['date'] ?? null,
      time: data['time'] ?? null,
      trackerIO: data['tracker_io'] ?? [],
    );
  }
}
