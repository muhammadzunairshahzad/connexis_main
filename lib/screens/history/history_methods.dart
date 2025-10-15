import 'package:connexistechnologies/models/basic_asset_list_model.dart';

class HistoryScreenMethods {
  static const CustomDuration = 4;

  static List<Map<String, dynamic>> initDurationDropDown() {
    return [
      {'id': 0, 'title': 'Select Duration'},
      {'id': 1, 'title': 'Last Hour'},
      {'id': 2, 'title': 'Today'},
      {'id': 3, 'title': 'Yesterday'},
      {'id': HistoryScreenMethods.CustomDuration, 'title': 'Custom'},
    ];
  }

  static List<BasicAssetListModel> initAssetDropDown() {
    return [BasicAssetListModel(assetId: '0', plateNo: 'Select Vehicle')];
  }
}
