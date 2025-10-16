import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CacheManager {
  static Future<void> saveData(String key, dynamic data) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, json.encode(data));
  }

  static Future<dynamic> getData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonData = prefs.getString(key);
    return jsonData != null ? json.decode(jsonData) : null;
  }
}
