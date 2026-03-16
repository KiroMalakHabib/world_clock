// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Horloge Mondiale';

  @override
  String get clocksTab => 'Horloges';

  @override
  String get favoritesTab => 'Favoris';

  @override
  String get compareTab => 'Comparer';

  @override
  String get plannerTab => 'Planificateur';

  @override
  String get converterTab => 'Convertisseur';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get searchHint => 'Rechercher des villes ou fuseaux horaires...';

  @override
  String get addCity => 'Ajouter une ville';

  @override
  String get removeCity => 'Supprimer';

  @override
  String get removeFavorite => 'Retirer des favoris';

  @override
  String get addToFavorites => 'Ajouter aux favoris';

  @override
  String get pinToTop => 'Épingler en haut';

  @override
  String get unpinFromTop => 'Désépingler';

  @override
  String get analogClock => 'Analogique';

  @override
  String get digitalClock => 'Numérique';

  @override
  String get daytime => 'Jour';

  @override
  String get nighttime => 'Nuit';

  @override
  String get noClocks =>
      'Aucune horloge. Appuyez sur + pour ajouter une ville.';

  @override
  String get noFavorites =>
      'Aucun favori. Ajoutez des villes depuis l\'écran des horloges.';

  @override
  String get noResults => 'Aucun résultat trouvé.';

  @override
  String get meetingPlannerTitle => 'Planificateur de réunions';

  @override
  String get findBestTime => 'Trouver le meilleur horaire';

  @override
  String get addParticipant => 'Ajouter un participant';

  @override
  String get workingHours => 'Heures de travail';

  @override
  String get bestMeetingTimes => 'Meilleurs horaires de réunion';

  @override
  String get noOverlap => 'Aucune heure de travail commune trouvée.';

  @override
  String get convertTime => 'Convertir l\'heure';

  @override
  String get fromZone => 'De';

  @override
  String get toZone => 'Vers';

  @override
  String get selectTimezone => 'Sélectionner un fuseau horaire';

  @override
  String get compareTimezones => 'Comparer les fuseaux horaires';

  @override
  String get selectZonesToCompare => 'Sélectionnez des fuseaux à comparer';

  @override
  String get businessHours => 'Heures de bureau';

  @override
  String get themeTitle => 'Thème';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get languageTitle => 'Langue';

  @override
  String get timeFormatTitle => 'Format de l\'heure';

  @override
  String get format12h => '12 heures';

  @override
  String get format24h => '24 heures';

  @override
  String get about => 'À propos';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String currentTimeIn(String cityName) {
    return 'Heure actuelle à $cityName';
  }

  @override
  String hoursAhead(String hours) {
    return '${hours}h d\'avance';
  }

  @override
  String hoursBehind(String hours) {
    return '${hours}h de retard';
  }

  @override
  String get sameTime => 'Même heure';

  @override
  String get cancel => 'Annuler';

  @override
  String get ok => 'OK';

  @override
  String get delete => 'Supprimer';

  @override
  String get confirm => 'Confirmer';
}
