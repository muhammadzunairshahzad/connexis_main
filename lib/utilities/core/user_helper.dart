import 'package:connexistechnologies/utilities/storage/secure_storage.dart';

class UserHelper {
  static Future<String> username() async {
    SecureStorage _secureStorage = SecureStorage();

    return await _secureStorage.readStore('username');
  }

  static Future<String> clientId() async {
    SecureStorage _secureStorage = SecureStorage();

    return _secureStorage.readStore('clientId');
  }
}
