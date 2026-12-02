import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  final asyncPrefs = SharedPreferencesAsync();

  Future<String?> getToken() async {
    return await asyncPrefs.getString('token');
  }

  Future<void> setToken(String? token) async {
    await asyncPrefs.setString('token', token ?? '');
  }

  Future<String?> getName() async {
    return await asyncPrefs.getString('name');
  }

  Future<void> setName(String? name) async {
    await asyncPrefs.setString('name', name ?? '');
  }

  Future<String?> getEmail() async {
    return await asyncPrefs.getString('email');
  }

  Future<void> setEmail(String? email) async {
    await asyncPrefs.setString('email', email ?? '');
  }
}
