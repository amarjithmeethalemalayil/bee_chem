import 'package:shared_preferences/shared_preferences.dart';

class SaveData {
  static const String _key = 'email';
  static Future<void> saveString(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, value);
  }

  static Future<String?> getString() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  static Future<void> updateString(String newValue) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, newValue);
  }

  static Future<void> deleteString() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  static Future<bool> hasData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_key);
  }
}
