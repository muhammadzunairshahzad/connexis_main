class BasicAssetListModel {
  final String assetId;
  final String? plateNo;

  BasicAssetListModel({required this.assetId, this.plateNo});

  @override
  String toString() {
    return plateNo ?? 'No Plate Number';
  }
}
