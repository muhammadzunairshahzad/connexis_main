class AssetModel {
  String assetId;
  String plateNo;

  AssetModel({
    required this.assetId,
    required this.plateNo,
  });

  factory AssetModel.fromDynamicData(dynamic data) {
    return AssetModel(
        assetId: data['assetId'] ?? data['vehicle_id'],
        plateNo: data["plateNo"] ?? "N/A");
  }
}
