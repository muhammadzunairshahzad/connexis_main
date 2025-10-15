import 'package:connexistechnologies/models/profile_model.dart';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/screens/home/home_screen.dart';
import 'package:connexistechnologies/services/base_service.dart';
import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:flutter/cupertino.dart';

class ProfileService extends BaseService {
  Future<ProfileModel?> info() async {
    this.method = 'get';
    ResponseModel _responseModel = await this.request('profile_info');
    ProfileModel? profile;

    if (_responseModel.status == 200) {
      profile = ProfileModel(
        firstName: _responseModel.body['first_name'] ?? "N/A",
        lastName: _responseModel.body['last_name'] ?? "N/A",
        phoneNumber: _responseModel.body['customer_info']['mobile_1'] ?? "N/A",
        email: _responseModel.body['email'] ?? "N/A",
        dateOfBirth: _responseModel.body['date_of_birth'] ?? "N/A",
      );
    }

    return profile;
  }

  Future<void> update({
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String dateOfBirth,
    required String email,
  }) async {
    this.method = 'post';
    this.data = {
      'first_name': firstName,
      'last_name': lastName,
      'phone_number': phoneNumber,
      'date_of_birth': dateOfBirth,
      'email': email,
    };

    ResponseModel _responseModel = await this.request('profile_update');

    if (_responseModel.status == 200) {
      Helper.showErrorAlert(
        context,
        title: 'Success',
        content: _responseModel.message ?? "Congrats!",
        onPressed: () => Navigator.pushNamedAndRemoveUntil(
            this.context, HomeScreen.id, (route) => false),
      );
    }
  }
}
