import 'package:connexistechnologies/models/current_asset_status_model.dart';

class CurrentAssetStatusGroupModel {
  List<CurrentAssetStatusModel>? list;

  CurrentAssetStatusGroupModel({this.list});

  factory CurrentAssetStatusGroupModel.fromDynamicDataList(
      List<dynamic> parsedJson) {
    List<CurrentAssetStatusModel> list = [];
    list = parsedJson
        .map((i) => CurrentAssetStatusModel.fromDynamicData(i))
        .toList();

    return new CurrentAssetStatusGroupModel(list: list);
  }
}
