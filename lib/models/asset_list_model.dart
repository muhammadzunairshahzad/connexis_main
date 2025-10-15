import 'package:connexistechnologies/models/asset.model.dart';
import 'package:connexistechnologies/models/latest.location.model.dart';

class AssetListModel {
  final AssetModel? asset;
  final LatestLocationModel? latestLocationModel;
  final List<AssetListModel>? list;

  AssetListModel({
    this.asset,
    this.latestLocationModel,
    this.list,
  });

  factory AssetListModel.fromDynamicData(dynamic data) {
    return AssetListModel(
      asset: AssetModel.fromDynamicData(data),
      latestLocationModel: LatestLocationModel.fromDynamicData(data),
    );
  }

  factory AssetListModel.fromDynamicDataList(List<dynamic> parsedJson) {
    List<AssetListModel> list = [];
    list = parsedJson.map((i) => AssetListModel.fromDynamicData(i)).toList();

    return new AssetListModel(list: list);
  }
}
