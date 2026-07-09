import 'package:shared_preferences/shared_preferences.dart';

class PreferencesManager {


  static final PreferencesManager _instance = PreferencesManager._internal();

  factory PreferencesManager (){
    return _instance;
  }

  PreferencesManager._internal();

  late final SharedPreferences _prefs;

  init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  Future<bool> setString(String key, String value) {
    return _prefs.setString(key, value);
  }
bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  Future<bool> setBool(String key, bool value) {
    return _prefs.setBool(key, value);
  }

  Future<bool> remove(String key) {
    return _prefs.remove(key);
  }
}