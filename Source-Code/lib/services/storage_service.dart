import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/quiz_attempt.dart';
import '../models/scenario_check.dart';
import '../models/user_session.dart';

class StorageService {
  StorageService._();

  static final StorageService instance = StorageService._();

  static const _bookmarksKey = 'photora_bookmarks_v1';
  static const _checksKey = 'photora_saved_checks_v1';
  static const _highScoreKey = 'photora_quiz_high_score_v1';
  static const _completedLessonsKey = 'photora_completed_lessons_v1';
  static const _quizHistoryKey = 'photora_quiz_history_v1';
  static const _darkModeKey = 'photora_dark_mode_v1';
  static const _dailyTipsNotifKey = 'photora_notif_daily_tips_v1';
  static const _quizNotifKey = 'photora_notif_quiz_reminders_v1';
  static const _lawUpdatesNotifKey = 'photora_notif_law_updates_v1';
  static const _sessionKey = 'photora_session_v1';
  static const _accountsKey = 'photora_accounts_v1';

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

  Future<Set<String>> loadCompletedLessons() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_completedLessonsKey) ?? const <String>[];
    return list.toSet();
  }

  Future<void> saveCompletedLessons(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_completedLessonsKey, ids.toList());
  }

  Future<List<QuizAttempt>> loadQuizHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_quizHistoryKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(QuizAttempt.fromJson)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveQuizHistory(List<QuizAttempt> history) async {
    final prefs = await SharedPreferences.getInstance();
    final trimmed = history.take(15).map((a) => a.toJson()).toList();
    await prefs.setString(_quizHistoryKey, jsonEncode(trimmed));
  }

  Future<bool?> loadDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey);
  }

  Future<void> saveDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, isDark);
  }

  Future<Map<String, bool>> loadNotificationPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'dailyTips': prefs.getBool(_dailyTipsNotifKey) ?? true,
      'quizReminders': prefs.getBool(_quizNotifKey) ?? true,
      'legalUpdates': prefs.getBool(_lawUpdatesNotifKey) ?? true,
    };
  }

  Future<void> saveNotificationPref(String key, bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    final storageKey = switch (key) {
      'dailyTips' => _dailyTipsNotifKey,
      'quizReminders' => _quizNotifKey,
      'legalUpdates' => _lawUpdatesNotifKey,
      _ => _dailyTipsNotifKey,
    };
    await prefs.setBool(storageKey, enabled);
  }

  Future<UserSession?> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_sessionKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return UserSession.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveSession(UserSession session) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, jsonEncode(session.toJson()));
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  Future<List<LocalAccount>> loadAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_accountsKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(LocalAccount.fromJson)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<bool> registerAccount(LocalAccount account) async {
    final prefs = await SharedPreferences.getInstance();
    final accounts = await loadAccounts();
    final exists = accounts.any(
      (a) => a.email.toLowerCase() == account.email.toLowerCase(),
    );
    if (exists) return false;
    final updated = [...accounts, account];
    await prefs.setString(
      _accountsKey,
      jsonEncode(updated.map((a) => a.toJson()).toList()),
    );
    return true;
  }

  Future<LocalAccount?> authenticate(String email, String password) async {
    final accounts = await loadAccounts();
    for (final account in accounts) {
      if (account.email.toLowerCase() == email.trim().toLowerCase() &&
          account.password == password) {
        return account;
      }
    }
    return null;
  }
}
