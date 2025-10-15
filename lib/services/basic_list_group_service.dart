import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:connexistechnologies/models/basic_asset_list_model.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/services/base_service.dart';
import 'package:flutter/cupertino.dart';

import '../models/basic_group_model.dart';
import '../utilities/core/helper.dart';
import 'auth_service.dart';

class BasicListGroupService extends BaseService {
  Future<List<BasicGroupListModel>> groups() async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return [];
    }

    ResponseModel _responseModel = await this.request('basic_groups');
    List<BasicGroupListModel> _basicGroupList = [];

    if (_responseModel.status == 200) {
      print(
          "*********************************************************${_responseModel.body}*******************************");
      for (var group in _responseModel.body) {
        _basicGroupList.add(
          BasicGroupListModel(
            groupId: group['group_id'],
            groupName: group['group_name'],
          ),
        );
      }
    }

    return _basicGroupList;
  }

  Future<List<BasicAssetListModel>> assetsByGroups(String groupId) async {
    bool isConnected = await AuthService.hasNetwork(context);

    if (!isConnected) {
      return [];
    }
    print("groupID: $groupId");
    String customUrl =
        '${generateUrl('basic_assets_by_groups')}/$groupId/assets/list';
    print(this.requestUrl);
    ResponseModel _responseModel = await this.request("", customUrl: customUrl);
    List<BasicAssetListModel> _basicAssetList = [];

    if (_responseModel.status == 200 && _responseModel.body != null) {
      for (var asset in _responseModel.body) {
        _basicAssetList.add(
          BasicAssetListModel(
            assetId: asset['vehicle_id'] ?? 'Unknown',
            plateNo: asset['plate_no'] ?? 'Unknown',
          ),
        );
      }
    } else {
      print('Error: Response status is not 200 or body is null.');
    }

    return _basicAssetList;
  }

  Future<List<BasicAssetListModel>> assetsByGroups3s(String groupId) async {
    print("groupID: $groupId");
    String customUrl =
        '${generateUrl('basic_assets_by_groups')}/$groupId/assets/list';
    this.requestUrl = this.generateUrl('basic_assets_by_groups') +
        '/' +
        groupId +
        '/assets/list';
    print(this.requestUrl);
    ResponseModel _responseModel = await this.request("", customUrl: customUrl);
    List<BasicAssetListModel> _basicAssetList = [];

    if (_responseModel.status == 200) {
      for (var asset in _responseModel.body) {
        _basicAssetList.add(
          BasicAssetListModel(
            assetId: asset['data']['vehicle_id'],
            plateNo: asset['data']['plate_no'],
          ),
        );
      }
    }

    return _basicAssetList;
  }
}
