// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ساعة العالم';

  @override
  String get clocksTab => 'الساعات';

  @override
  String get favoritesTab => 'المفضلة';

  @override
  String get compareTab => 'مقارنة';

  @override
  String get plannerTab => 'المخطط';

  @override
  String get converterTab => 'المحول';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get searchHint => 'ابحث عن المدن أو المناطق الزمنية...';

  @override
  String get addCity => 'إضافة مدينة';

  @override
  String get removeCity => 'إزالة';

  @override
  String get removeFavorite => 'إزالة من المفضلة';

  @override
  String get addToFavorites => 'إضافة إلى المفضلة';

  @override
  String get pinToTop => 'تثبيت في الأعلى';

  @override
  String get unpinFromTop => 'إلغاء التثبيت';

  @override
  String get analogClock => 'تناظري';

  @override
  String get digitalClock => 'رقمي';

  @override
  String get daytime => 'نهار';

  @override
  String get nighttime => 'ليل';

  @override
  String get noClocks => 'لا توجد ساعات بعد. اضغط + لإضافة مدينة.';

  @override
  String get noFavorites => 'لا توجد مفضلات بعد. أضف مدناً من شاشة الساعات.';

  @override
  String get noResults => 'لم يتم العثور على نتائج.';

  @override
  String get meetingPlannerTitle => 'مخطط الاجتماعات';

  @override
  String get findBestTime => 'ابحث عن أفضل وقت';

  @override
  String get addParticipant => 'إضافة مشارك';

  @override
  String get workingHours => 'ساعات العمل';

  @override
  String get bestMeetingTimes => 'أفضل أوقات الاجتماع';

  @override
  String get noOverlap => 'لا توجد ساعات عمل متداخلة.';

  @override
  String get convertTime => 'تحويل الوقت';

  @override
  String get fromZone => 'من';

  @override
  String get toZone => 'إلى';

  @override
  String get selectTimezone => 'اختر المنطقة الزمنية';

  @override
  String get compareTimezones => 'مقارنة المناطق الزمنية';

  @override
  String get selectZonesToCompare => 'اختر مناطق للمقارنة';

  @override
  String get businessHours => 'ساعات العمل';

  @override
  String get themeTitle => 'المظهر';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get timeFormatTitle => 'تنسيق الوقت';

  @override
  String get format12h => '12 ساعة';

  @override
  String get format24h => '24 ساعة';

  @override
  String get about => 'حول';

  @override
  String version(String version) {
    return 'الإصدار $version';
  }

  @override
  String currentTimeIn(String cityName) {
    return 'الوقت الحالي في $cityName';
  }

  @override
  String hoursAhead(String hours) {
    return '$hours ساعة متقدمة';
  }

  @override
  String hoursBehind(String hours) {
    return '$hours ساعة متأخرة';
  }

  @override
  String get sameTime => 'نفس الوقت';

  @override
  String get cancel => 'إلغاء';

  @override
  String get ok => 'موافق';

  @override
  String get delete => 'حذف';

  @override
  String get confirm => 'تأكيد';
}
