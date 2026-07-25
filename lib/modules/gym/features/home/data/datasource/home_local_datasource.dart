import 'package:shared_preferences/shared_preferences.dart';

class HomeLocalDataSource {
  static const String _userNameKey = 'user_name';
  static const String _allowMultipleSessionsTodayKey =
      'allow_multiple_sessions_today';

  final SharedPreferences _preferences;

  HomeLocalDataSource(this._preferences);

  String? getUserName() {
    final value = _preferences.getString(_userNameKey)?.trim();
    if (value == null || value.isEmpty) return null;
    return value;
  }

  Future<void> saveUserName(String name) {
    return _preferences.setString(_userNameKey, name.trim());
  }

  Future<void> clearUserName() {
    return _preferences.remove(_userNameKey);
  }

  Future<void> clearAll() async {
    await _preferences.remove(_userNameKey);
    await _preferences.remove(_allowMultipleSessionsTodayKey);
  } 

  bool getAllowMultipleSessionsToday() {
    return _preferences.getBool(_allowMultipleSessionsTodayKey) ?? false;
  }

  Future<void> saveAllowMultipleSessionsToday(bool value) {
    return _preferences.setBool(_allowMultipleSessionsTodayKey, value);
  }
}