import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/scenario_check.dart';

class StorageService {
  StorageService._();

  static final StorageService instance = StorageService._();

  static const _bookmarksKey = 'photora_bookmarks_v1';
  static const _checksKey = 'photora_saved_checks_v1';
  static const _highScoreKey = 'photora_quiz_high_score_v1';
  static const _darkModeKey = 'photora_dark_mode_v1';

  Future<Set<String>> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_bookmarksKey) ?? const <String>[];
    return list.toSet();
  }

  Future<void> saveBookmarks(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, ids.toList());
  }

  Future<List<SavedCheck>> loadChecks() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_checksKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(SavedCheck.fromJson)
        .toList();
  }

  Future<void> saveChecks(List<SavedCheck> checks) async {
    final prefs = await SharedPreferences.getInstance();
    final trimmed = checks.take(20).map((c) => c.toJson()).toList();
    await prefs.setString(_checksKey, jsonEncode(trimmed));
  }

  Future<int> loadQuizHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_highScoreKey) ?? 0;
  }

  Future<void> saveQuizHighScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_highScoreKey, score);
  }

  Future<bool?> loadDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey);
  }

  Future<void> saveDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, isDark);
  }
}
