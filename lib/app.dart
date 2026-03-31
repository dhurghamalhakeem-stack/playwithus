import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/dummy_matches.dart';
import 'data/dummy_locations.dart';
import 'models/app_settings.dart';
import 'models/match_request.dart';
import 'models/user_profile.dart';
import 'screens/create_match_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';
import 'screens/match_details_screen.dart';
import 'screens/my_activity_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/signup_screen.dart';
import 'services/session_storage.dart';
import 'utils/app_routes.dart';
import 'utils/app_strings.dart';
import 'utils/theme.dart';

class PlayJoinApp extends StatefulWidget {
  const PlayJoinApp({super.key});

  @override
  State<PlayJoinApp> createState() => _PlayJoinAppState();
}

class _PlayJoinAppState extends State<PlayJoinApp> {
  final List<MatchRequest> _matches = List<MatchRequest>.from(dummyMatches);
  AppSettings _settings = const AppSettings(
    isDarkMode: false,
    language: AppLanguage.english,
    location: 'Istanbul',
  );
  bool _isInitialized = false;
  bool _isLoggedIn = false;
  UserProfile _userProfile = const UserProfile(
    fullName: 'Omar Player',
    email: 'player@example.com',
  );

  @override
  void initState() {
    super.initState();
    _loadSessionState();
  }

  Future<void> _loadSessionState() async {
    final isLoggedIn = await SessionStorage.isLoggedIn();
    final savedProfile = await SessionStorage.getProfile();

    if (!mounted) {
      return;
    }

    setState(() {
      _isLoggedIn = isLoggedIn;
      if (savedProfile != null) {
        _userProfile = savedProfile;
      }
      _isInitialized = true;
    });
  }

  void _createMatch(MatchRequest match) {
    setState(() {
      _matches.insert(0, match);
    });
  }

  void _joinMatch(String matchId) {
    setState(() {
      final index = _matches.indexWhere((match) => match.id == matchId);
      if (index == -1) {
        return;
      }

      final match = _matches[index];
      if (!match.isOpen || match.isJoinedByUser) {
        return;
      }

      _matches[index] = match.copyWith(
        joinedPlayers: match.joinedPlayers + 1,
        isJoinedByUser: true,
      );
    });
  }

  void _openMatchDetails(BuildContext context, MatchRequest match) {
    Navigator.of(context)
        .push<bool>(
          MaterialPageRoute<bool>(
            builder: (routeContext) => MatchDetailsScreen(
              match: match,
              onJoinMatch: () => _joinMatch(match.id),
            ),
          ),
        )
        .then((didJoin) {
          if (didJoin != true || !context.mounted) {
            return;
          }

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppStrings.joinedSnackBar(_settings.language)),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppTheme.primaryGreen,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          );
        });
  }

  void _updateTheme(bool isDarkMode) {
    setState(() {
      _settings = _settings.copyWith(isDarkMode: isDarkMode);
    });
  }

  void _updateLanguage(AppLanguage language) {
    setState(() {
      _settings = _settings.copyWith(language: language);
    });
  }

  void _updateLocation(String location) {
    setState(() {
      _settings = _settings.copyWith(location: location);
    });
  }

  Future<void> _loginUser({
    required String email,
    required String password,
  }) async {
    final storedProfile = await SessionStorage.getProfile();
    final fullName = storedProfile?.fullName ?? _fallbackNameFromEmail(email);

    await SessionStorage.saveLoginSession(
      fullName: fullName,
      email: email,
      password: password,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isLoggedIn = true;
      _userProfile = UserProfile(fullName: fullName, email: email);
    });
  }

  Future<void> _signUpUser({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await SessionStorage.saveRegisteredUser(
      fullName: fullName,
      email: email,
      password: password,
    );
    await SessionStorage.saveLoginSession(
      fullName: fullName,
      email: email,
      password: password,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isLoggedIn = true;
      _userProfile = UserProfile(fullName: fullName, email: email);
    });
  }

  Future<void> _logoutUser(BuildContext context) async {
    await SessionStorage.logout();

    if (!mounted || !context.mounted) {
      return;
    }

    setState(() {
      _isLoggedIn = false;
    });

    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
  }

  String _fallbackNameFromEmail(String email) {
    final username = email.split('@').first.trim();
    if (username.isEmpty) {
      return 'Community Member';
    }

    final normalized = username.replaceAll(RegExp(r'[._-]+'), ' ');
    return normalized
        .split(' ')
        .where((part) => part.isNotEmpty)
        .map(
          (part) =>
              '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}',
        )
        .join(' ');
  }

  ThemeMode get _safeThemeMode {
    return _settings.isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  Locale get _safeLocale {
    switch (_settings.language) {
      case AppLanguage.english:
        return const Locale('en');
      case AppLanguage.turkish:
        return const Locale('tr');
      case AppLanguage.german:
        return const Locale('de');
    }
  }

  String? _nextRouteAfterSplash() {
    if (!_isInitialized) {
      return null;
    }
    return _isLoggedIn ? AppRoutes.mainShell : AppRoutes.login;
  }

  Widget _buildMainShell(BuildContext context) {
    return MainShell(
      homeScreen: HomeScreen(
        matches: _matches,
        onMatchTap: (match) => _openMatchDetails(context, match),
      ),
      createMatchScreen: CreateMatchScreen(onCreateMatch: _createMatch),
      myActivityScreen: MyActivityScreen(
        matches: _matches,
        onMatchTap: (match) => _openMatchDetails(context, match),
      ),
      settingsScreen: SettingsScreen(
        settings: _settings,
        availableLocations: dummyLocations,
        userProfile: _userProfile,
        onThemeChanged: _updateTheme,
        onLanguageChanged: _updateLanguage,
        onLocationChanged: _updateLocation,
        onLogout: () => _logoutUser(context),
      ),
      language: _settings.language,
    );
  }

  Route<dynamic>? _onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case AppRoutes.login:
        return MaterialPageRoute<void>(
          builder: (_) => LoginScreen(onLogin: _loginUser),
          settings: routeSettings,
        );
      case AppRoutes.signup:
        return MaterialPageRoute<void>(
          builder: (_) => SignUpScreen(onCreateAccount: _signUpUser),
          settings: routeSettings,
        );
      case AppRoutes.mainShell:
        return MaterialPageRoute<void>(
          builder: (context) => _buildMainShell(context),
          settings: routeSettings,
        );
      case AppRoutes.splash:
      default:
        return MaterialPageRoute<void>(
          builder: (_) => SplashScreen(
            subtitle: AppStrings.appSubtitle(_settings.language),
            nextRoute: _nextRouteAfterSplash(),
          ),
          settings: routeSettings,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PlayJoin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _safeThemeMode,
      locale: _safeLocale,
      supportedLocales: const [Locale('en'), Locale('tr'), Locale('de')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: SplashScreen(
        subtitle: AppStrings.appSubtitle(_settings.language),
        nextRoute: _nextRouteAfterSplash(),
      ),
      onGenerateRoute: _onGenerateRoute,
    );
  }
}
