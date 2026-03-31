import '../models/app_settings.dart';

class AppStrings {
  const AppStrings._();

  static String appSubtitle(AppLanguage language) {
    switch (language) {
      case AppLanguage.english:
        return 'Find open football matches, fill missing slots, and get on the field faster.';
      case AppLanguage.turkish:
        return 'Acik futbol maclarini bul, eksik kadrolari tamamla ve sahaya daha hizli cik.';
      case AppLanguage.german:
        return 'Finde offene Fussballspiele, fuelle freie Plaetze und komm schneller aufs Feld.';
    }
  }

  static String homeLabel(AppLanguage language) {
    switch (language) {
      case AppLanguage.english:
        return 'Home';
      case AppLanguage.turkish:
        return 'Ana Sayfa';
      case AppLanguage.german:
        return 'Start';
    }
  }

  static String createMatchLabel(AppLanguage language) {
    switch (language) {
      case AppLanguage.english:
        return 'Create Match';
      case AppLanguage.turkish:
        return 'Mac Olustur';
      case AppLanguage.german:
        return 'Spiel Erstellen';
    }
  }

  static String myActivityLabel(AppLanguage language) {
    switch (language) {
      case AppLanguage.english:
        return 'My Activity';
      case AppLanguage.turkish:
        return 'Aktivitelerim';
      case AppLanguage.german:
        return 'Meine Aktivitaet';
    }
  }

  static String settingsLabel(AppLanguage language) {
    switch (language) {
      case AppLanguage.english:
        return 'Settings';
      case AppLanguage.turkish:
        return 'Ayarlar';
      case AppLanguage.german:
        return 'Einstellungen';
    }
  }

  static String joinedSnackBar(AppLanguage language) {
    switch (language) {
      case AppLanguage.english:
        return 'You joined the match successfully.';
      case AppLanguage.turkish:
        return 'Maca basariyla katildiniz.';
      case AppLanguage.german:
        return 'Du bist dem Spiel erfolgreich beigetreten.';
    }
  }

  static String settingsTitle(AppLanguage language) {
    switch (language) {
      case AppLanguage.english:
        return 'Settings';
      case AppLanguage.turkish:
        return 'Ayarlar';
      case AppLanguage.german:
        return 'Einstellungen';
    }
  }
}
