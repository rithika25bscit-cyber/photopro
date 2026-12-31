import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import 'models/law_topic.dart';
import 'models/quiz_attempt.dart';
import 'models/scenario_check.dart';
import 'models/user_session.dart';
import 'screens/auth/guest_login_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/checker_screen.dart';
import 'screens/home_screen.dart';
import 'screens/laws_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/toolkit_screen.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';
import 'widgets/glass_surface.dart';

class PhotoraApp extends StatefulWidget {
  const PhotoraApp({super.key});

  @override
  State<PhotoraApp> createState() => _PhotoraAppState();
}

enum _AuthPage { login, signup, guest }

class _PhotoraAppState extends State<PhotoraApp> {
  bool _showSplash = true;
  _AuthPage _authPage = _AuthPage.login;
  UserSession? _session;
  int _selectedIndex = 0;
  bool _isDarkMode = false;
  bool _dailyTipsEnabled = true;
  bool _quizRemindersEnabled = true;
  bool _legalUpdatesEnabled = true;
  bool _showQuizFirst = true;
  LegalStatus? _lawsStatusFilter;
  String? _lawsCategoryFilter;
  Set<String> _bookmarks = {};
  Set<String> _completedLessons = {};
  List<QuizAttempt> _quizHistory = [];
  List<SavedCheck> _savedChecks = [];
  int _highScore = 0;

  @override
  void initState() {
    super.initState();
    _loadPersistedState();
  }

  Future<void> _loadPersistedState() async {
    final storage = StorageService.instance;
    final results = await Future.wait<dynamic>([
      storage.loadBookmarks(),
      storage.loadChecks(),
      storage.loadQuizHighScore(),
      storage.loadDarkMode(),
      storage.loadSession(),
      storage.loadCompletedLessons(),
      storage.loadQuizHistory(),
      storage.loadNotificationPrefs(),
    ]);
    if (!mounted) return;
    final notifPrefs = results[7] as Map<String, bool>;
    setState(() {
      _bookmarks = results[0] as Set<String>;
      _savedChecks = results[1] as List<SavedCheck>;
      _highScore = results[2] as int;
      final savedDark = results[3] as bool?;
      if (savedDark != null) {
        _isDarkMode = savedDark;
      }
      _session = results[4] as UserSession?;
      _completedLessons = results[5] as Set<String>;
      _quizHistory = results[6] as List<QuizAttempt>;
      _dailyTipsEnabled = notifPrefs['dailyTips'] ?? true;
      _quizRemindersEnabled = notifPrefs['quizReminders'] ?? true;
      _legalUpdatesEnabled = notifPrefs['legalUpdates'] ?? true;
    });
  }

  void _onAuthenticated(UserSession session) {
    setState(() {
      _session = session;
      _selectedIndex = 0;
    });
  }

  void _signOut() {
    StorageService.instance.clearSession();
    setState(() {
      _session = null;
      _authPage = _AuthPage.login;
    });
  }

  void _toggleTheme() {
    final next = !_isDarkMode;
    setState(() => _isDarkMode = next);
    StorageService.instance.saveDarkMode(next);
  }

  void _toggleDailyTips(bool enabled) {
    setState(() => _dailyTipsEnabled = enabled);
    StorageService.instance.saveNotificationPref('dailyTips', enabled);
  }

  void _toggleQuizReminders(bool enabled) {
    setState(() => _quizRemindersEnabled = enabled);
    StorageService.instance.saveNotificationPref('quizReminders', enabled);
  }

  void _toggleLegalUpdates(bool enabled) {
    setState(() => _legalUpdatesEnabled = enabled);
    StorageService.instance.saveNotificationPref('legalUpdates', enabled);
  }

  void _toggleBookmark(String id) {
    final next = Set<String>.from(_bookmarks);
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    setState(() => _bookmarks = next);
    StorageService.instance.saveBookmarks(next);
  }

  void _saveCheck(SavedCheck check) {
    final next = [check, ..._savedChecks].take(20).toList();
    setState(() => _savedChecks = next);
    StorageService.instance.saveChecks(next);
  }

  void _removeCheck(String id) {
    final next = _savedChecks.where((c) => c.id != id).toList();
    setState(() => _savedChecks = next);
    StorageService.instance.saveChecks(next);
  }

  void _clearChecks() {
    setState(() => _savedChecks = []);
    StorageService.instance.saveChecks(const []);
  }

  void _updateHighScore(int score) {
    setState(() => _highScore = score);
    StorageService.instance.saveQuizHighScore(score);
  }

  void _toggleLessonCompleted(String id) {
    final next = Set<String>.from(_completedLessons);
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    setState(() => _completedLessons = next);
    StorageService.instance.saveCompletedLessons(next);
  }

  void _recordQuizAttempt(QuizAttempt attempt) {
    final next = [attempt, ..._quizHistory].take(15).toList();
    setState(() => _quizHistory = next);
    StorageService.instance.saveQuizHistory(next);
  }

  void _clearQuizHistory() {
    setState(() => _quizHistory = []);
    StorageService.instance.saveQuizHistory(const []);
  }

  void _openLawsWithStatus(LegalStatus status) {
    setState(() {
      _lawsStatusFilter = status;
      _lawsCategoryFilter = null;
      _selectedIndex = 1;
    });
  }

  void _openLawsWithCategory(String category) {
    setState(() {
      _lawsCategoryFilter = category;
      _lawsStatusFilter = null;
      _selectedIndex = 1;
    });
  }

  void _openQuizTab(bool quizFirst) {
    setState(() {
      _showQuizFirst = quizFirst;
      _selectedIndex = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        session: _session,
        bookmarks: _bookmarks,
        highScore: _highScore,
        savedCheckCount: _savedChecks.length,
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
        onToggleBookmark: _toggleBookmark,
        onNavigate: (index) => setState(() => _selectedIndex = index),
        onOpenLawsWithStatus: _openLawsWithStatus,
        onOpenLawsWithCategory: _openLawsWithCategory,
        onOpenQuizTab: _openQuizTab,
        onSignOut: _signOut,
      ),
      LawsScreen(
        bookmarks: _bookmarks,
        onToggleBookmark: _toggleBookmark,
        completedLessons: _completedLessons,
        onToggleCompleted: _toggleLessonCompleted,
        initialStatusFilter: _lawsStatusFilter,
        initialCategoryFilter: _lawsCategoryFilter,
      ),
      CheckerScreen(onSaveCheck: _saveCheck),
      QuizScreen(
        highScore: _highScore,
        onNewHighScore: _updateHighScore,
        showQuizFirst: _showQuizFirst,
        onQuizCompleted: _recordQuizAttempt,
      ),
      ToolkitScreen(
        session: _session,
        isDarkMode: _isDarkMode,
        dailyTipsEnabled: _dailyTipsEnabled,
        quizRemindersEnabled: _quizRemindersEnabled,
        legalUpdatesEnabled: _legalUpdatesEnabled,
        savedChecks: _savedChecks,
        bookmarksCount: _bookmarks.length,
        completedLessons: _completedLessons,
        quizHistory: _quizHistory,
        highScore: _highScore,
        onToggleTheme: _toggleTheme,
        onToggleDailyTips: _toggleDailyTips,
        onToggleQuizReminders: _toggleQuizReminders,
        onToggleLegalUpdates: _toggleLegalUpdates,
        onClearChecks: _clearChecks,
        onRemoveCheck: _removeCheck,
        onClearQuizHistory: _clearQuizHistory,
        onSignOut: _signOut,
      ),
    ];

    final mainShell = PhotoraAmbientBackground(
      key: const ValueKey('photora_main_shell'),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: IndexedStack(index: _selectedIndex, children: screens),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: _isDarkMode ? 0.18 : 0.78),
                    width: 1.2,
                  ),
                ),
                child: NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: 'Home',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.menu_book_outlined),
                      selectedIcon: Icon(Icons.menu_book_rounded),
                      label: 'Laws',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.fact_check_outlined),
                      selectedIcon: Icon(Icons.fact_check_rounded),
                      label: 'Check',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.quiz_outlined),
                      selectedIcon: Icon(Icons.quiz_rounded),
                      label: 'Quiz',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.shield_outlined),
                      selectedIcon: Icon(Icons.shield_rounded),
                      label: 'Toolkit',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    Widget activeView;
    if (_showSplash) {
      activeView = SplashScreen(
        key: const ValueKey('photora_splash'),
        onComplete: () => setState(() => _showSplash = false),
      );
    } else if (_session == null) {
      switch (_authPage) {
        case _AuthPage.login:
          activeView = LoginScreen(
            key: const ValueKey('photora_login'),
            onAuthenticated: _onAuthenticated,
            onGoToSignup: () => setState(() => _authPage = _AuthPage.signup),
            onGoToGuest: () => setState(() => _authPage = _AuthPage.guest),
          );
        case _AuthPage.signup:
          activeView = SignupScreen(
            key: const ValueKey('photora_signup'),
            onAuthenticated: _onAuthenticated,
            onGoToLogin: () => setState(() => _authPage = _AuthPage.login),
            onGoToGuest: () => setState(() => _authPage = _AuthPage.guest),
          );
        case _AuthPage.guest:
          activeView = GuestLoginScreen(
            key: const ValueKey('photora_guest'),
            onAuthenticated: _onAuthenticated,
            onGoToLogin: () => setState(() => _authPage = _AuthPage.login),
            onGoToSignup: () => setState(() => _authPage = _AuthPage.signup),
          );
      }
    } else {
      activeView = mainShell;
    }

    return MaterialApp(
      title: 'Photora — Legal Awareness',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: child,
        ),
        child: activeView,
      ),
    );
  }
}
