import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode appTheme = ThemeMode.dark;
  String appLanguage = 'en';

  SettingsProvider() {
    loadSettings();
  }


  void loadSettings() async {
    final prefs = await SharedPreferences.getInstance();


    bool isDark = prefs.getBool('isDark') ?? true;
    appTheme = isDark ? ThemeMode.dark : ThemeMode.light;

    appLanguage = prefs.getString('lang') ?? 'en';

    notifyListeners();
  }

  void changeTheme(ThemeMode newTheme) async {
    if (appTheme == newTheme) return;
    appTheme = newTheme;
    notifyListeners();


    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isDark', newTheme == ThemeMode.dark);
  }

  void changeLanguage(String newLang) async {
    if (appLanguage == newLang) return;
    appLanguage = newLang;
    notifyListeners();


    final prefs = await SharedPreferences.getInstance();
    prefs.setString('lang', newLang);
  }
}