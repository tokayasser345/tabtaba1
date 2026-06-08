import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettingsService extends ChangeNotifier {
  static final AppSettingsService _instance = AppSettingsService._internal();
  factory AppSettingsService() => _instance;
  AppSettingsService._internal();

  ThemeMode _currentTheme = ThemeMode.light;
  ThemeMode get currentTheme => _currentTheme;

  Locale _currentLocale = const Locale('en');
  Locale get currentLocale => _currentLocale;

  Map<String, String> _translations = {};

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Load Theme
    final themeIndex = prefs.getInt('app_theme_mode') ?? 0;
    _currentTheme = ThemeMode.values[themeIndex];

    // Load Locale
    final langCode = prefs.getString('app_locale') ?? 'en';
    _currentLocale = Locale(langCode);

    if (langCode == 'ar') {
      await loadTranslations();
    }
  }

  Future<void> setTheme(ThemeMode mode) async {
    if (_currentTheme == mode) return;
    _currentTheme = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('app_theme_mode', mode.index);
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    if (_currentLocale == locale) return;
    _currentLocale = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_locale', locale.languageCode);
    
    if (locale.languageCode == 'ar') {
      await loadTranslations();
    } else {
      _translations = {};
    }
    notifyListeners();
  }

  Future<void> loadTranslations() async {
    try {
      final jsonString = await rootBundle.loadString('lib/l10n/patient_ar.json');
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      _translations = jsonMap.map((key, value) => MapEntry(key, value.toString()));
    } catch (e) {
      debugPrint('Error loading translations: \$e');
    }
  }

  String translate(String key) {
    if (_currentLocale.languageCode == 'en') return key;
    final normalizedKey = key.toLowerCase().replaceAll(' ', '_');
    return _translations[normalizedKey] ?? key;
  }
}
