import 'dart:convert';
import 'package:connexistechnologies/models/response_model.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:http/http.dart' as http;

class HttpRequest {
  Future<String> getTimeZoneId() async {
    try {
      final String timeZone = await FlutterTimezone.getLocalTimezone();
      print('Device TimeZone: $timeZone');
      return timeZone; // e.g., Asia/Karachi, Asia/Kolkata, America/New_York
    } catch (e) {
      print('Failed to get time zone: $e');
      return 'UTC'; // fallback
    }
  }

  final storage = SecureStorage();
  Map _contentTypes = {
    'json': 'application/json',
    'undefined': 'undefined',
    'form': 'application/x-www-form-urlencoded; charset=utf-8',
    'enctype': 'multipart/form-data',
  };

  Future<ResponseModel> get(String url) async {
    print("Http req: $url");
    var headers = await this.setHeader();
    final response = await http.get(Uri.parse(url), headers: headers);
    return ResponseModel.fromJson(json.decode(response.body));
  }

  Future<ResponseModel> post(String url, Map<String, String> body,
      {contentType = 'json'}) async {
    var headers = await this.setHeader(contentType: contentType);
    final response =
        await http.post(Uri.parse(url), body: body, headers: headers);
    return response.body.isNotEmpty
        ? ResponseModel.fromJson(json.decode(response.body))
        : ResponseModel(status: 400, message: 'Something went wrong!');
  }

  Future<ResponseModel> put(String url, Map<String, dynamic> body) async {
    var headers = await this.setHeader();
    final response =
        await http.put(Uri.parse(url), body: body, headers: headers);
    return ResponseModel.fromJson(json.decode(response.body));
  }

  setHeader({contentType = 'json'}) async {
    String jwt = await storage.readStore('token');
    String token = await storage.readStore('firebaseToken');
    String timeZoneId = await getTimeZoneId();
    jwt = jwt ?? '';
    var headers = {
      'Accept': this.getContentType(type: contentType),
      'time-zone': timeZoneId,
      'Authorization': 'Bearer ' + jwt,
      'firebase-token': token,
    };
    print("Header $headers");
    return headers;
  }

  String getContentType({type = 'json'}) {
    return this._contentTypes[type];
  }
}
