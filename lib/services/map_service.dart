import 'package:connexistechnologies/models/current_asset_status_group_model.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/services/base_service.dart';

class MapService extends BaseService {
  Future<ResponseModel> listAssets() async {
    return await this.request('map_list_assets');
  }

  Future<dynamic> currentLocation(String assetId) async {
    dynamic body;
    String customUrl =
        "${generateUrl('map_current_location')}?assetId=$assetId";

    ResponseModel _responseModel = await this.request("", customUrl: customUrl);
    if (_responseModel.status == 200) {
      body = _responseModel.body;
    }

    return body;
  }

  Future<CurrentAssetStatusGroupModel> currentLocationAssetByGroupId(
      String groupId) async {
    String cURL =
        "https://cims-panel.connexistechnologies.com/api/bMK38z7WFfXR/client/mobile/groups/$groupId/assets/current-location";
    String customUrl =
        "${generateUrl('track_group')}/$groupId/assets/current-location";
    // String customURL =
    //     "https://webtrack-api.connexistechnologies.com/api/bMK38z7WFfXR/client/mobile/dashboard/latest-location/$groupId";

    ResponseModel _responseModel = await this.request("", customUrl: customUrl);
    CurrentAssetStatusGroupModel _currentAssetStatusGroupModel =
        CurrentAssetStatusGroupModel.fromDynamicDataList([]);
    if (_responseModel.status == 200) {
      _currentAssetStatusGroupModel =
          CurrentAssetStatusGroupModel.fromDynamicDataList(_responseModel.body);
    }
    return _currentAssetStatusGroupModel;
  }

  Future<dynamic> followAsset(
      {required String assetId, required String plateNo}) async {
    dynamic body;
    String customUrl = "${generateUrl('map_follow')}?assetId=$assetId";
    // String customURL =
    //     "https://webtrack-api.connexistechnologies.com/api/bMK38z7WFfXR/client/mobile/map/follow?assetId=$assetId";
    ResponseModel _responseModel = await this.request("", customUrl: customUrl);
    if (_responseModel.status == 200) {
      body = _responseModel.body;
    }

    return body;
  }
}
