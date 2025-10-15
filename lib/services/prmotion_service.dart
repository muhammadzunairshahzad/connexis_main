import 'package:connexistechnologies/models/promotion_model.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/services/base_service.dart';

class PromotionService extends BaseService {
  Future<List<PromotionModel>> get() async {
    ResponseModel _responseModel =
        await this.request('promotion', loader: false);

    List<PromotionModel> list = [];
    print("Pro: ${_responseModel.body}");
    if (_responseModel.status == 200 &&
        _responseModel.body != null &&
        _responseModel.body.length > 0) {
      list = _responseModel.body
          .map<PromotionModel>((v) => PromotionModel.fromDynamicData(v))
          .toList();
    }

    return list;
  }
}
