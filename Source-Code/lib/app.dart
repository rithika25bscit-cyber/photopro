import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import 'models/law_topic.dart';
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
import 'widgets/glass_container.dart';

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
  bool _isDarkMode = true;
  bool _showQuizFirst = true;
  LegalStatus? _lawsStatusFilter;
  Set<String> _bookmarks = {};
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
    ]);
    if (!mounted) return;
    setState(() {
      _bookmarks = results[0] as Set<String>;
      _savedChecks = results[1] as List<SavedCheck>;
      _highScore = results[2] as int;
      final savedDark = results[3] as bool?;
      if (savedDark != null) {
        _isDarkMode = savedDark;
      }
      _session = results[4] as UserSession?;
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

  void _openLawsWithStatus(LegalStatus status) {
    setState(() {
      _lawsStatusFilter = status;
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
        onOpenQuizTab: _openQuizTab,
      ),
      LawsScreen(
        bookmarks: _bookmarks,
        onToggleBookmark: _toggleBookmark,
        initialStatusFilter: _lawsStatusFilter,
      ),
      CheckerScreen(onSaveCheck: _saveCheck),
      QuizScreen(
        highScore: _highScore,
        onNewHighScore: _updateHighScore,
        showQuizFirst: _showQuizFirst,
      ),
      ToolkitScreen(
        session: _session,
        savedChecks: _savedChecks,
        onClearChecks: _clearChecks,
        onRemoveCheck: _removeCheck,
        onSignOut: _signOut,
      ),
    ];

    final mainShell = AuroraBackground(
      key: const ValueKey('photora_main_shell'),
      isDark: _isDarkMode,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: IndexedStack(index: _selectedIndex, children: screens),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: _isDarkMode
                        ? Colors.white.withValues(alpha: 0.18)
                        : Colors.white.withValues(alpha: 0.85),
                    width: 1.1,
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
