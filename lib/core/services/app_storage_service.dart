import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AppStorageService {
  Future<void> write({required String key, required String value});
  Future<String?> read({required String key});
  Future<void> delete({required String key});
  Future<void> clear();

  Future<void> setToken(String token);
  Future<String?> getToken();
  Future<void> deleteToken();

  Future<void> saveUser(String userJson);
  Future<String?> getUser();
  Future<void> deleteUser();
}

@LazySingleton(as: AppStorageService)
class AppStorageServiceImpl implements AppStorageService {
  static const _tokenKey = 'app_auth_token';
  static const _userKey = 'app_auth_user';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  @override
  Future<void> write({required String key, required String value}) async {
    final prefs = await _prefs;
    await prefs.setString(key, value);
  }

  @override
  Future<String?> read({required String key}) async {
    final prefs = await _prefs;
    return prefs.getString(key);
  }

  @override
  Future<void> delete({required String key}) async {
    final prefs = await _prefs;
    await prefs.remove(key);
  }

  @override
  Future<void> clear() async {
    final prefs = await _prefs;
    await prefs.clear();
  }

  @override
  Future<void> setToken(String token) => write(key: _tokenKey, value: token);

  @override
  Future<String?> getToken() => read(key: _tokenKey);

  @override
  Future<void> deleteToken() => delete(key: _tokenKey);

  @override
  Future<void> saveUser(String userJson) =>
      write(key: _userKey, value: userJson);

  @override
  Future<String?> getUser() => read(key: _userKey);

  @override
  Future<void> deleteUser() => delete(key: _userKey);
}
