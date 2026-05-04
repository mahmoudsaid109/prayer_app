// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Muslim App';

  @override
  String get prayerTimes => 'Prayer Times';

  @override
  String get quran => 'Quran';

  @override
  String get azkar => 'Azkar';

  @override
  String get settings => 'Settings';

  @override
  String get fajr => 'Fajr';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String get nextPrayer => 'Next Prayer';

  @override
  String prayerNotificationTitle(String prayerName) {
    return 'It\'s time for $prayerName prayer';
  }

  @override
  String get prayerNotificationBody => 'Come to prayer, come to success';

  @override
  String get kahfTitle => 'Surah Al-Kahf 📖';

  @override
  String get kahfBody =>
      'A light between the two Fridays. Don\'t forget to read Surah Al-Kahf.';

  @override
  String get fastingMondayTitle => 'Monday Fasting 🌙';

  @override
  String get fastingMondayBody =>
      'Deeds are presented on Monday and Thursday, and I love that my deeds are presented while I am fasting.';

  @override
  String get fastingThursdayTitle => 'Thursday Fasting 🌙';

  @override
  String get fastingThursdayBody =>
      'Tomorrow is Thursday, don\'t forget the intention to fast to earn the reward.';
}
