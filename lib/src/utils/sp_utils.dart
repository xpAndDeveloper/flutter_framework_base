import 'package:shared_preferences/shared_preferences.dart';

class SpUtils {
  static SharedPreferences? _prefs;
  static SpUtils? _instance;

  SpUtils._();

  static Future<SpUtils> getInstance() async {
    if (_instance == null) {
      _prefs = await SharedPreferences.getInstance();
      _instance = SpUtils._();
    }
    return _instance!;
  }

  void set<T>(String key, T data) {
    if (data is String) {
      _prefs?.setString(key, data);
    } else if (data is double) {
      _prefs?.setDouble(key, data);
    } else if (data is int) {
      _prefs?.setInt(key, data);
    } else if (data is bool) {
      _prefs?.setBool(key, data);
    } else if (data is List<String>) {
      _prefs?.setStringList(key, data);
    }
  }

  T? get<T>(String key) {
    final value = _prefs?.get(key);
    if (value != null) return value as T;
    return null;
  }

  Future<void> remove(String key) async => _prefs?.remove(key);

  Future<void> clear() async => _prefs?.clear();
}
