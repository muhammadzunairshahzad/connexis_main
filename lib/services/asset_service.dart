import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:connexistechnologies/models/asset_detail_model.dart';
import 'package:connexistechnologies/models/asset_list_model.dart';
import 'package:connexistechnologies/screens/asset/asset_detail_screen_methods.dart';
import 'package:connexistechnologies/screens/asset/asset_list_screen_method.dart';
import 'package:connexistechnologies/services/base_service.dart';
import 'package:flutter/cupertino.dart';

import '../utilities/core/helper.dart';
import 'auth_service.dart';

class AssetService extends BaseService {
  Future<Map<String, dynamic>> summary() async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return {};
    }

    this.method = 'get';
    return AssetListMethod.assignSummaryData(
        await this.request('asset_summary'));
  }

  Future<List<AssetListModel>?> list() async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return [];
    }
    this.method = 'get';
    return AssetListMethod.assignAssetListData(
      await this.request('asset_list', loader: false),
    );
  }

  Future<AssetDetailModel> detail(String assetId) async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return AssetDetailModel();
    }

    String customUrl = "${generateUrl('asset_detail')}/$assetId";
    // this.requestUrl = this.generateUrl('asset_detail') + '/' + assetId;
    return AssetDetailMethod.assignAssetDetail(
        await this.request("", customUrl: customUrl));
  }
}
