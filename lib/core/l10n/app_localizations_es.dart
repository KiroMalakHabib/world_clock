// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Reloj Mundial';

  @override
  String get clocksTab => 'Relojes';

  @override
  String get favoritesTab => 'Favoritos';

  @override
  String get compareTab => 'Comparar';

  @override
  String get plannerTab => 'Planificador';

  @override
  String get converterTab => 'Convertidor';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get searchHint => 'Buscar ciudades o zonas horarias...';

  @override
  String get addCity => 'Agregar ciudad';

  @override
  String get removeCity => 'Eliminar';

  @override
  String get removeFavorite => 'Eliminar de favoritos';

  @override
  String get addToFavorites => 'Agregar a favoritos';

  @override
  String get pinToTop => 'Fijar arriba';

  @override
  String get unpinFromTop => 'Desfijar';

  @override
  String get analogClock => 'Analógico';

  @override
  String get digitalClock => 'Digital';

  @override
  String get daytime => 'Día';

  @override
  String get nighttime => 'Noche';

  @override
  String get noClocks => 'No hay relojes aún. Toca + para agregar una ciudad.';

  @override
  String get noFavorites =>
      'No hay favoritos aún. Agrega ciudades desde la pantalla de relojes.';

  @override
  String get noResults => 'No se encontraron resultados.';

  @override
  String get meetingPlannerTitle => 'Planificador de reuniones';

  @override
  String get findBestTime => 'Encontrar mejor horario';

  @override
  String get addParticipant => 'Agregar participante';

  @override
  String get workingHours => 'Horas laborales';

  @override
  String get bestMeetingTimes => 'Mejores horarios de reunión';

  @override
  String get noOverlap => 'No se encontraron horas laborales superpuestas.';

  @override
  String get convertTime => 'Convertir hora';

  @override
  String get fromZone => 'De';

  @override
  String get toZone => 'A';

  @override
  String get selectTimezone => 'Seleccionar zona horaria';

  @override
  String get compareTimezones => 'Comparar zonas horarias';

  @override
  String get selectZonesToCompare => 'Selecciona zonas para comparar';

  @override
  String get businessHours => 'Horas laborales';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get timeFormatTitle => 'Formato de hora';

  @override
  String get format12h => '12 horas';

  @override
  String get format24h => '24 horas';

  @override
  String get about => 'Acerca de';

  @override
  String version(String version) {
    return 'Versión $version';
  }

  @override
  String currentTimeIn(String cityName) {
    return 'Hora actual en $cityName';
  }

  @override
  String hoursAhead(String hours) {
    return '${hours}h adelante';
  }

  @override
  String hoursBehind(String hours) {
    return '${hours}h atrás';
  }

  @override
  String get sameTime => 'Misma hora';

  @override
  String get cancel => 'Cancelar';

  @override
  String get ok => 'Aceptar';

  @override
  String get delete => 'Eliminar';

  @override
  String get confirm => 'Confirmar';
}
