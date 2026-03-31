enum AppLanguage {
  english,
  turkish,
  german;

  String get label {
    switch (this) {
      case AppLanguage.english:
        return 'English';
      case AppLanguage.turkish:
        return 'Turkish';
      case AppLanguage.german:
        return 'German';
    }
  }
}

class AppSettings {
  const AppSettings({
    required this.isDarkMode,
    required this.language,
    required this.location,
  });

  final bool isDarkMode;
  final AppLanguage language;
  final String location;

  AppSettings copyWith({
    bool? isDarkMode,
    AppLanguage? language,
    String? location,
  }) {
    return AppSettings(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      language: language ?? this.language,
      location: location ?? this.location,
    );
  }
}
