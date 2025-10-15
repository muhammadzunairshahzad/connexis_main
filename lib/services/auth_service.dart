import 'dart:io';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/screens/auth/login_screen.dart';
import 'package:connexistechnologies/screens/auth/update_password_screen.dart';
import 'package:connexistechnologies/screens/auth/verify_reset_password_code_screen.dart';
import 'package:connexistechnologies/screens/home/home_screen.dart';
import "package:connexistechnologies/services/base_service.dart";
import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:connexistechnologies/utilities/core/validator.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class AuthService extends BaseService {
  static Future<bool> hasNetwork(BuildContext context) async {
    try {
      final result = await InternetAddress.lookup('example.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      Helper.showErrorAlert(
        context,
        title: 'No Internet Connection',
        content: 'Please check your internet connection and try again later.',
        onPressed: () {
          Navigator.pop(context);
        },
      );
      return false;
    }
  }

  Future<void> login(String email, String password, bool rememberMe) async {
    if (email.isEmpty || password.isEmpty) {
      Helper.showErrorAlert(context,
          title: 'Error', content: 'Please fill all required fields');
      return;
    }
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    bool isConnected = await hasNetwork(context);

    if (!isConnected) {
      return;
    }
    this.method = 'post';
    Map<String, String> body = {
      'username': email,
      'password': password,
      'login_type': '3',
      'remember_me': rememberMe.toString(),
    };
    this.data = body;
    try {
      var response = await this.request('login');
      print("Auth Body: ${response.body}");
      print("Auth Msg: ${response.message}");
      print("Auth Status: ${response.status}");
      if (response.status == 200) {
        this.storage.setStore('token', response.body['token']);
        this.storage.setStore('username', response.body['info']['custom_name']);
        this.storage.setStore('clientId', response.body['info']['client_id']);
        if (rememberMe == true) {
          this.storage.setStore('rememberMe', "1");
        } else {
          this.storage.setStore('rememberMe', "0");
        }
        Navigator.pushNamedAndRemoveUntil(
            context, HomeScreen.id, (Route<dynamic> route) => false);
      } else {
        Helper.showErrorAlert(context,
            title: 'Login Failed',
            content:
                response.message ?? 'Invalid credentials. Please try again.');
      }
    } catch (e) {
      Helper.showErrorAlert(context,
          title: 'Error', content: 'An unexpected error occurred.');
    }
  }

  Future<bool> checkAuth() async {
    bool isConnected = await hasNetwork(context);

    if (!isConnected) return false;
    String token = await storage.readStore('token');
    var response = await this.request('check');
    if (response.status == 200) {
      return true;
    }

    return false;
  }

  Future<void> forgetPassword(String email) async {
    if (Validator.validateEmail(email)) {
      SystemChannels.textInput.invokeMethod('TextInput.hide');
      this.method = 'post';
      Map<String, String> body = {'email': email};
      this.data = body;
      var response = await this.request('forget_password');
      if (response.status == 200) {
        Helper.showErrorAlert(
          this.context,
          title: 'Success',
          content: response.message ?? "Congrats!",
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
              this.context, VerifyResetPasswordCodeScreen.id, (route) => false,
              arguments: email),
        );
      }
    } else {
      Helper.showErrorAlert(this.context,
          title: 'Error', content: 'Please fill all required fields');
    }
  }

  Future<void> verifyResetPasswordCode(String email, String code) async {
    if (Validator.validateResetCode(code)) {
      SystemChannels.textInput.invokeMethod('TextInput.hide');
      this.method = 'post';
      Map<String, String> body = {'email': email, 'code': code};
      this.data = body;
      var response = await this.request('verify_reset_password_code');
      if (response.status == 200) {
        Navigator.pushNamedAndRemoveUntil(
            this.context, UpdatePasswordScreen.id, (route) => false,
            arguments: response.body['id'].toString());
      }
    } else {
      Helper.showErrorAlert(this.context,
          title: 'Error', content: 'Please check your code');
    }
  }

  Future<void> updatePassword(
      String id, String password, String confirmPassword) async {
    if (Validator.validatePasswordsMatch(password, confirmPassword) &&
        Validator.validatePassword(password)) {
      SystemChannels.textInput.invokeMethod('TextInput.hide');
      this.method = 'post';
      Map<String, String> body = {'id': id, 'password': password};
      this.data = body;
      var response = await this.request('update_password');
      if (response.status == 200) {
        Helper.showErrorAlert(
          this.context,
          title: 'Success',
          content: 'Your password updated successfully.',
          onPressed: () => {
            Navigator.pushNamedAndRemoveUntil(
                this.context, LoginScreen.id, (route) => false)
          },
        );
      }
    } else {
      Helper.showErrorAlert(this.context,
          title: 'Error', content: 'Please check your password fields');
    }
  }

  Future<void> logout() async {
    this.request('logout').then((ResponseModel responseModel) {
      if (responseModel.status == 200) {
        this.deactivateFirebaseToken();
        this.storage.deleteAll();
        Navigator.pushNamedAndRemoveUntil(
            this.context, LoginScreen.id, (route) => false);
      }
    });

    return null;
  }

  Future<void> logout2() async {
    this.request('logout').then((ResponseModel responseModel) {
      if (responseModel.status == 400) {
        this.deactivateFirebaseToken();
        this.storage.deleteAll();
        Navigator.pushNamedAndRemoveUntil(
            this.context, LoginScreen.id, (route) => false);
      }
    });
    Navigator.pushNamedAndRemoveUntil(
        this.context, LoginScreen.id, (route) => false);
    return null;
  }

  void storeFirebaseToken(token) async {
    this.method = 'post';
    this.contentType = 'json';
    this.data = {'token': token};
    ResponseModel _responseModel = await this
        .request('firebase_active_token', loader: false, alertBox: false);
    if (_responseModel.status == 200) {
      storage..setStore("firebaseToken", token);
    }
  }

  void deactivateFirebaseToken() async {
    String token = await storage.readStore('firebaseToken');
    if (token != "") {
      this.method = 'post';
      this.contentType = 'json';
      this.data = {'token': token};
      ResponseModel _responseModel =
          await this.request('firebase_deactivate_token', loader: false);
      if (_responseModel.status == 200) {
        storage.deleteStore("firebaseToken");
      }
    }
  }
}
