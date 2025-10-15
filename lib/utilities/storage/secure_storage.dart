import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final storage = FlutterSecureStorage();

  void setStore(String key, String data) async {
    await storage.write(key: key, value: data);
  }

  Future<String> readStore(String key) async {
    String? value = await storage.read(key: key);
    return value ?? ''; // return an empty string if the value is null
  }

  readAll(void Function(Map<String, String>) callback) async {
    Map<String, String> allData = await storage.readAll();
    callback(allData); // Pass the data to the callback
  }

  void deleteStore(String key) async {
    await storage.delete(key: key);
  }

  void deleteAll() async {
    await storage.deleteAll();
  }
}
