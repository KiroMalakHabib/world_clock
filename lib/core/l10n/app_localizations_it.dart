// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Orologio Mondiale';

  @override
  String get clocksTab => 'Orologi';

  @override
  String get favoritesTab => 'Preferiti';

  @override
  String get compareTab => 'Confronta';

  @override
  String get plannerTab => 'Pianificatore';

  @override
  String get converterTab => 'Convertitore';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get searchHint => 'Cerca città o fusi orari...';

  @override
  String get addCity => 'Aggiungi città';

  @override
  String get removeCity => 'Rimuovi';

  @override
  String get removeFavorite => 'Rimuovi dai preferiti';

  @override
  String get addToFavorites => 'Aggiungi ai preferiti';

  @override
  String get pinToTop => 'Fissa in alto';

  @override
  String get unpinFromTop => 'Sgancia';

  @override
  String get analogClock => 'Analogico';

  @override
  String get digitalClock => 'Digitale';

  @override
  String get daytime => 'Giorno';

  @override
  String get nighttime => 'Notte';

  @override
  String get noClocks => 'Nessun orologio. Tocca + per aggiungere una città.';

  @override
  String get noFavorites =>
      'Nessun preferito. Aggiungi città dalla schermata degli orologi.';

  @override
  String get noResults => 'Nessun risultato trovato.';

  @override
  String get meetingPlannerTitle => 'Pianificatore riunioni';

  @override
  String get findBestTime => 'Trova il miglior orario';

  @override
  String get addParticipant => 'Aggiungi partecipante';

  @override
  String get workingHours => 'Orario di lavoro';

  @override
  String get bestMeetingTimes => 'Migliori orari per la riunione';

  @override
  String get noOverlap => 'Nessun orario di lavoro sovrapposto trovato.';

  @override
  String get convertTime => 'Converti ora';

  @override
  String get fromZone => 'Da';

  @override
  String get toZone => 'A';

  @override
  String get selectTimezone => 'Seleziona fuso orario';

  @override
  String get compareTimezones => 'Confronta fusi orari';

  @override
  String get selectZonesToCompare => 'Seleziona fusi da confrontare';

  @override
  String get businessHours => 'Orario d\'ufficio';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get timeFormatTitle => 'Formato ora';

  @override
  String get format12h => '12 ore';

  @override
  String get format24h => '24 ore';

  @override
  String get about => 'Informazioni';

  @override
  String version(String version) {
    return 'Versione $version';
  }

  @override
  String currentTimeIn(String cityName) {
    return 'Ora attuale a $cityName';
  }

  @override
  String hoursAhead(String hours) {
    return '${hours}h avanti';
  }

  @override
  String hoursBehind(String hours) {
    return '${hours}h indietro';
  }

  @override
  String get sameTime => 'Stessa ora';

  @override
  String get cancel => 'Annulla';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Elimina';

  @override
  String get confirm => 'Conferma';
}
