// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'World Clock';

  @override
  String get clocksTab => 'Clocks';

  @override
  String get favoritesTab => 'Favorites';

  @override
  String get compareTab => 'Compare';

  @override
  String get plannerTab => 'Planner';

  @override
  String get converterTab => 'Converter';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get searchHint => 'Search cities or time zones...';

  @override
  String get addCity => 'Add City';

  @override
  String get removeCity => 'Remove';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get addToFavorites => 'Add to favorites';

  @override
  String get pinToTop => 'Pin to top';

  @override
  String get unpinFromTop => 'Unpin';

  @override
  String get analogClock => 'Analog';

  @override
  String get digitalClock => 'Digital';

  @override
  String get daytime => 'Daytime';

  @override
  String get nighttime => 'Nighttime';

  @override
  String get noClocks => 'No clocks yet. Tap + to add a city.';

  @override
  String get noFavorites =>
      'No favorites yet. Add cities from the clock screen.';

  @override
  String get noResults => 'No results found.';

  @override
  String get meetingPlannerTitle => 'Meeting Planner';

  @override
  String get findBestTime => 'Find Best Time';

  @override
  String get addParticipant => 'Add Participant';

  @override
  String get workingHours => 'Working Hours';

  @override
  String get bestMeetingTimes => 'Best Meeting Times';

  @override
  String get noOverlap => 'No overlapping working hours found.';

  @override
  String get convertTime => 'Convert Time';

  @override
  String get fromZone => 'From';

  @override
  String get toZone => 'To';

  @override
  String get selectTimezone => 'Select timezone';

  @override
  String get compareTimezones => 'Compare Timezones';

  @override
  String get selectZonesToCompare => 'Select zones to compare';

  @override
  String get businessHours => 'Business Hours';

  @override
  String get themeTitle => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get languageTitle => 'Language';

  @override
  String get timeFormatTitle => 'Time Format';

  @override
  String get format12h => '12-hour';

  @override
  String get format24h => '24-hour';

  @override
  String get about => 'About';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String currentTimeIn(String cityName) {
    return 'Current time in $cityName';
  }

  @override
  String hoursAhead(String hours) {
    return '${hours}h ahead';
  }

  @override
  String hoursBehind(String hours) {
    return '${hours}h behind';
  }

  @override
  String get sameTime => 'Same time';

  @override
  String get cancel => 'Cancel';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Delete';

  @override
  String get confirm => 'Confirm';
}
