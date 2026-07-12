import 'package:shared_preferences/shared_preferences.dart';

class HomeLocalDataSource {
  static const String _userNameKey = 'user_name';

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
}
