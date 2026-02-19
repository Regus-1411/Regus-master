import 'package:flutter/material.dart';

enum AppLanguage { english, telugu }

class AppLocalizations {
  final AppLanguage language;

  AppLocalizations(this.language);

  // Month names
  List<String> get monthNames {
    switch (language) {
      case AppLanguage.english:
        return [
          'January',
          'February',
          'March',
          'April',
          'May',
          'June',
          'July',
          'August',
          'September',
          'October',
          'November',
          'December',
        ];
      case AppLanguage.telugu:
        return [
          'జనవరి',
          'ఫిబ్రవరి',
          'మార్చి',
          'ఏప్రిల్',
          'మే',
          'జూన్',
          'జూలై',
          'ఆగస్టు',
          'సెప్టెంబర్',
          'అక్టోబర్',
          'నవంబర్',
          'డిసెంబర్',
        ];
    }
  }

  // Weekday headers (short form)
  List<String> get weekdayHeaders {
    switch (language) {
      case AppLanguage.english:
        return ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
      case AppLanguage.telugu:
        return ['ఆ', 'సో', 'మం', 'బు', 'గు', 'శు', 'శ'];
    }
  }

  // App title
  String get appTitle {
    switch (language) {
      case AppLanguage.english:
        return 'Calendar';
      case AppLanguage.telugu:
        return 'క్యాలెండర్';
    }
  }

  // Events section
  String get eventsTitle {
    switch (language) {
      case AppLanguage.english:
        return 'Events';
      case AppLanguage.telugu:
        return 'కార్యక్రమాలు';
    }
  }

  String get noEventsMessage {
    switch (language) {
      case AppLanguage.english:
        return 'No events scheduled for this day.';
      case AppLanguage.telugu:
        return 'ఈ రోజుకు ఎటువంటి కార్యక్రమాలు లేవు.';
    }
  }

  // Dialog titles
  String get selectMonthTitle {
    switch (language) {
      case AppLanguage.english:
        return 'Select Month';
      case AppLanguage.telugu:
        return 'నెలను ఎంచుకోండి';
    }
  }

  String get selectYearTitle {
    switch (language) {
      case AppLanguage.english:
        return 'Select Year';
      case AppLanguage.telugu:
        return 'సంవత్సరాన్ని ఎంచుకోండి';
    }
  }

  // Language names
  String get languageEnglish {
    switch (language) {
      case AppLanguage.english:
        return 'English';
      case AppLanguage.telugu:
        return 'ఇంగ్లీష్';
    }
  }

  String get languageTelugu {
    switch (language) {
      case AppLanguage.english:
        return 'Telugu';
      case AppLanguage.telugu:
        return 'తెలుగు';
    }
  }
}

// Language Provider for state management
class LanguageProvider extends ChangeNotifier {
  AppLanguage _currentLanguage = AppLanguage.english;

  AppLanguage get currentLanguage => _currentLanguage;

  AppLocalizations get localizations => AppLocalizations(_currentLanguage);

  void toggleLanguage() {
    _currentLanguage = _currentLanguage == AppLanguage.english
        ? AppLanguage.telugu
        : AppLanguage.english;
    notifyListeners();
  }

  void setLanguage(AppLanguage language) {
    _currentLanguage = language;
    notifyListeners();
  }
}
