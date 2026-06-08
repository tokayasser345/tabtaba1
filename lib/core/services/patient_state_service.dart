import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PatientStateService extends ChangeNotifier {
  static final PatientStateService _instance = PatientStateService._internal();
  factory PatientStateService() => _instance;
  PatientStateService._internal();

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  Map<String, String> _translations = {};

  // Profile data for instant updates
  String _fullName = 'Mock User';
  String get fullName => _fullName;

  String _email = 'mock@example.com';
  String get email => _email;

  String? _profileImageUrl;
  String? get profileImageUrl => _profileImageUrl;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('patient_dark_mode') ?? false;
    final lang = prefs.getString('patient_lang') ?? 'en';
    _locale = Locale(lang);
    if (lang == 'ar') {
      await loadTranslations();
    }
    notifyListeners();
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('patient_dark_mode', _isDarkMode);
    notifyListeners();
  }

  Future<void> setLocale(String lang) async {
    _locale = Locale(lang);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('patient_lang', lang);
    if (lang == 'ar') {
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
      debugPrint('Error loading translations: $e');
    }
  }

  String translate(String key) {
    if (_locale.languageCode == 'en') return key;
    return _translations[key.toLowerCase().replaceAll(' ', '_')] ?? key;
  }

  void updateProfile({required String name, required String email, String? imageUrl}) {
    _fullName = name;
    _email = email;
    if (imageUrl != null) _profileImageUrl = imageUrl;
    notifyListeners();
  }
}
