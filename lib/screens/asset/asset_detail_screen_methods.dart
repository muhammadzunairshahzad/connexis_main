import 'package:connexistechnologies/models/asset_detail_model.dart';
import 'package:connexistechnologies/models/response_model.dart';

class AssetDetailMethod {
  static AssetDetailModel assignAssetDetail(ResponseModel responseModel) {
    AssetDetailModel _assetDetailModel = AssetDetailModel();
    if (responseModel.status == 200) {
      _assetDetailModel.receivingDateTime = responseModel.body['receiving_date_time'];
      _assetDetailModel.speed = responseModel.body['speed'];
      _assetDetailModel.satellite = responseModel.body['satellite'];
      _assetDetailModel.address = responseModel.body['address'];
      _assetDetailModel.gsmSignal = responseModel.body['gsm_signal'];
      _assetDetailModel.ignition = responseModel.body['ignition'];
      _assetDetailModel.mainPower = responseModel.body['main_power'];
      _assetDetailModel.fuelLevel = responseModel.body['fuel_level'];
    }

    return _assetDetailModel;
  }
}
