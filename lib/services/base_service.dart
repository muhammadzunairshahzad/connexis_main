import 'dart:io';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/screens/auth/login_screen.dart';
import 'package:connexistechnologies/utilities/core/helper.dart';
import 'package:connexistechnologies/utilities/core/http_requests.dart';
import 'package:connexistechnologies/utilities/routes/api.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

class BaseService {
  Future<bool> isNetwork() async {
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

  final http = HttpRequest();
  final SecureStorage storage = SecureStorage();
  GlobalKey<State> key = GlobalKey<State>();

  late BuildContext context;
  String method = 'get';
  String requestUrl = '';
  String contentType = 'json';
  bool activateLoader = true;
  Map<String, String> data = {};

  BaseService() {
    this.method = 'get';
    this.contentType = 'json';
    this.activateLoader = true;
  }

  String generateUrl(String key) {
    print("generateURLKey $key");
    return Api.getUrl(key);
  }

  Future<ResponseModel> request(String key,
      {bool loader = true, bool alertBox = true, String? customUrl}) async {
    try {
      bool isConnected = await isNetwork();

      if (!isConnected) {
        ResponseModel(status: 0, message: "No internet connection");
      }

      ResponseModel response;
      var url = customUrl ?? generateUrl(key);
      print("URL: $url"); // Debug URL
      if (loader) {
        Helper.showLoader(this.context, this.key);
      }
      print("$url Process at point: 1");
      response = this.method == 'post'
          ? await http.post(url, data, contentType: contentType)
          : await http.get(url);
      print("$url Process at point: 2 ${response.status}");
      if (loader) {
        Helper.hideLoader(this.key);
      }
      if (response.status == 401) {
        print("$url Process at point: 3, 401 Error ${response.status}");
        _handleUnauthorized(response, alertBox, url);
      }
      if (response.status == 404) {
        print("$url Process at point: 4, 404 Error");
      } else if (response.status != 200) {
        print("$url Process at point: 5, Not 200 ${response.status}");
        _handleError(response, alertBox, url);
      }
      print("$url Process at point: 6, Shyed ok");
      print("Response: ${response}");

      return response;
    } catch (e) {
      print("base_service: $e");
      if (loader) {
        Helper.hideLoader(this.key);
      }
      rethrow;
    }
  }

  void _showNoInternetDialog() {
    // Show an alert dialog if no internet connection
    Helper.showErrorAlert(
      context,
      title: 'No Internet Connection',
      content: 'Please check your internet connection and try again later.',
      onPressed: () {
        Navigator.pop(context); // Close the dialog
      },
    );
  }

  void _handleUnauthorized(
      ResponseModel response, bool alertBox, String url) async {
    print("handleUnauthorized");
    storage.deleteAll();

    if (alertBox) {
      Helper.showErrorAlert(
        context,
        title: 'Unauthorized',
        content: response.message ?? 'Session expired, please log in again.',
        onPressed: () {
          Navigator.pushNamedAndRemoveUntil(
              context, LoginScreen.id, (route) => false);
        },
      );
    }
  }

  void _handleError(ResponseModel response, bool alertBox, String url) {
    print("Response handleError: $url ${response}");
    if (alertBox) {
      Helper.showErrorAlert(context,
          title: 'Error',
          content: "Error: ${response.message}" ?? 'Something went wrong',
          onPressed: () {
        Navigator.pop(context);
      });
    }
  }
}
