import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/services/base_service.dart';
import 'package:flutter/cupertino.dart';

import '../utilities/core/helper.dart';
import 'auth_service.dart';

class BasicListingService extends BaseService {
  Future<List<BasicAssetListModel>> assets() async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return [];
    }
    ResponseModel _responseModel = await this.request('basic_assets');
    List<BasicAssetListModel> _basicAssetList = [];

    if (_responseModel.status == 200) {
      for (var asset in _responseModel.body) {
        _basicAssetList.add(
          BasicAssetListModel(
            assetId: asset['vehicle_id'],
            plateNo: asset['vehicle_detail']['plate_no'],
          ),
        );
      }
    }

    return _basicAssetList;
  }
}
