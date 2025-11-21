import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  Color _primaryColor = Colors.blueAccent;
  Color _accentColor = Colors.orangeAccent;
  Color _backgroundColor = Colors.white;

  Color get primaryColor => _primaryColor;
  Color get accentColor => _accentColor;
  Color get backgroundColor => _backgroundColor;

  ThemeProvider() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final primaryColorValue = prefs.getInt('primaryColor') ?? Colors.blueAccent.value;
    final accentColorValue = prefs.getInt('accentColor') ?? Colors.orangeAccent.value;
    final bgColorValue = prefs.getInt('backgroundColor') ?? Colors.white.value;

    _primaryColor = Color(primaryColorValue);
    _accentColor = Color(accentColorValue);
    _backgroundColor = Color(bgColorValue);
    notifyListeners();
  }

  Future<void> setPrimaryColor(Color color) async {
    _primaryColor = color;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('primaryColor', color.value);
    notifyListeners();
  }

  Future<void> setAccentColor(Color color) async {
    _accentColor = color;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('accentColor', color.value);
    notifyListeners();
  }

  Future<void> setBackgroundColor(Color color) async {
    _backgroundColor = color;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('backgroundColor', color.value);
    notifyListeners();
  }

  Future<void> resetTheme() async {
    await setPrimaryColor(Colors.blueAccent);
    await setAccentColor(Colors.orangeAccent);
    await setBackgroundColor(Colors.white);
  }
}
