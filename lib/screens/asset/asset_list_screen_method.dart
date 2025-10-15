import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:connexistechnologies/models/asset_list_model.dart';
import 'package:connexistechnologies/models/current_asset_status_model.dart';
import 'package:connexistechnologies/models/latest.location.model.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/screens/map/map_methods.dart';
import 'package:connexistechnologies/values/asset_values.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:intl/intl.dart';

class AssetListMethod {
  static Map<String, int> initSummaryData() {
    return {
      "total": 0,
      "moving": 0,
      "stop": 0,
      "idle": 0,
      "nr": 0,
      "noGPS": 0,
    };
  }

  static Map<String, int> assignSummaryData(ResponseModel responseModel) {
    Map<String, int> _summary = AssetListMethod.initSummaryData();

    if (responseModel.status == 200) {
      _summary = {
        "total": responseModel.body['total'],
        "moving": responseModel.body['moving'],
        "stop": responseModel.body['stop'],
        "idle": responseModel.body['idle'],
        "nr": responseModel.body['nr'],
        "noGPS": responseModel.body['noGPS'],
      };
    }

    return _summary;
  }

  static List<AssetListModel>? assignAssetListData(
      ResponseModel responseModel) {
    List<AssetListModel>? _assetList = [];
    if (responseModel.status == 200) {
      print(
          "----RESPONSE MODEL ----------------${responseModel.body}----------------}");
      _assetList = AssetListModel.fromDynamicDataList(responseModel.body).list;
    }

    return _assetList;
  }

  static String assetStatusImage(String state) {
    String imageToLoad = AssetValues.redCarImage;
    print("---------------CAR STATE--------------$state---------------");
    switch (state) {
      case 'Idle':
        imageToLoad = AssetValues.yellowCarImage;
        break;
      case 'Moving':
        imageToLoad = AssetValues.greenCarImage;
        break;
      case 'Nr':
        imageToLoad = AssetValues.blackCarImage;
        break;
    }

    return imageToLoad;
  }

  static Color assetStatusColor(String state) {
    Color color = AppColors.primary;

    switch (state) {
      case 'Idle':
        color = AppColors.darkYellow;
        break;
      case 'Moving':
        color = AppColors.green;
        break;
      case 'Nr':
        color = AppColors.black;
        break;
    }

    return color;
  }

  static List<AssetListModel> filterAssets(List<AssetListModel> allAssets,
      {String status = MapMethods.assetTotal, required String search}) {
    List<AssetListModel> filteredAssets = [...allAssets];

    if (search.isNotEmpty) {
      filteredAssets = filteredAssets
          .where((element) => element.asset!.plateNo
              .toLowerCase()
              .contains(search.toLowerCase()))
          .toList();
    }

    if (status != MapMethods.assetTotal) {
      filteredAssets = filteredAssets
          .where((element) => element.latestLocationModel?.status == status)
          .toList();
    }

    return filteredAssets;
  }

  static updateAssetStatusInList(
      List<AssetListModel> allAssets,
      List<AssetListModel> filteredAssets,
      CurrentAssetStatusModel socketData,
      String selectedStatus,
      bool isSearching) {
    String? assetId = socketData.latestLocationModel?.asset?.assetId;
    List<AssetListModel> aAssets = [...allAssets];
    List<AssetListModel> fAssets = [...filteredAssets];

    AssetListModel? _allAsset = aAssets
        .firstWhereOrNull((element) => element.asset?.assetId == assetId);
    Map<String, dynamic> updatedInfo =
        AssetListMethod.updateAssetIO(_allAsset!, socketData);
    _allAsset = updatedInfo['updatedAsset'];

    AssetListModel? _filteredAsset = fAssets
        .firstWhereOrNull((element) => element.asset?.assetId == assetId);

    if (_filteredAsset != null && !updatedInfo['isStatusChanged']) {
      // update filtered asset when status not changed and found in filtered asset list
      _filteredAsset = updatedInfo['updatedAsset'];
    } else if (_filteredAsset == null &&
        updatedInfo['newStatus'] == selectedStatus &&
        !isSearching) {
      // add asset in filtered asset list when not exist and selected status match with current socket data status
      fAssets.add(_allAsset!);
    } else if (!isSearching &&
        selectedStatus != MapMethods.assetTotal) {
      fAssets.removeWhere((element) => element.asset?.assetId == assetId);
    }

    return {
      'allAssets': aAssets,
      'filteredAssets': fAssets,
      'oldStatus': updatedInfo['oldStatus'],
      'newStatus': updatedInfo['newStatus'],
    };
  }

  static Map<String, dynamic> updateAssetIO(
      AssetListModel asset, CurrentAssetStatusModel socketData) {
    LatestLocationModel? location = socketData.latestLocationModel;

    if (location == null || location.receivingDateTime == null) {
      // Handle null location or receivingDateTime
      return {
        'updatedAsset': asset,
        'isStatusChanged': false,
        'oldStatus': asset.latestLocationModel?.status,
        'newStatus': asset.latestLocationModel?.status,
      };
    }

    var dateTime = DateTime.parse(
        location.receivingDateTime ?? DateTime.now().toIso8601String());
    var localDateTime = dateTime.toLocal();
    var date = DateFormat('dd-MMM-yyyy').format(localDateTime);
    var time = DateFormat('hh:mma').format(localDateTime);
    final String? oldStatus = asset.latestLocationModel?.status;

    final String newStatus = MapMethods.assetStatusInterpreter(
        location.speed?.toInt() ?? 0, location.trackerIO);
    bool isStatusChanged = newStatus != asset.latestLocationModel?.status;

    asset.latestLocationModel?.date = date.toString();
    asset.latestLocationModel?.time = time.toString().toLowerCase();
    asset.latestLocationModel?.formattedAddress = location.formattedAddress;
    asset.latestLocationModel?.speed = location.speed;
    asset.latestLocationModel?.status = newStatus;

    return {
      'updatedAsset': asset,
      'isStatusChanged': isStatusChanged,
      'oldStatus': oldStatus,
      'newStatus': newStatus,
    };
  }
}
