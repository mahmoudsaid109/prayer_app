// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'تطبيق المسلم';

  @override
  String get prayerTimes => 'الصلاة';

  @override
  String get quran => 'القرآن';

  @override
  String get azkar => 'الأذكار';

  @override
  String get settings => 'الإعدادات';

  @override
  String get fajr => 'الفجر';

  @override
  String get dhuhr => 'الظهر';

  @override
  String get asr => 'العصر';

  @override
  String get maghrib => 'المغرب';

  @override
  String get isha => 'العشاء';

  @override
  String get nextPrayer => 'الصلاة القادمة';

  @override
  String get timeRemaining => 'الوقت المتبقي';
}
