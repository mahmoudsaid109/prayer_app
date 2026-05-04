class PrayerDayModel {
  final DateTime fajr;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;
  
  final String nextPrayerCode; // كود الصلاة القادمة (fajr, dhuhr...) لنترجمه في الواجهة
  final DateTime nextPrayerTime; // وقت الصلاة القادمة للعداد التنازلي
  final String cityName;

  PrayerDayModel({
    required this.fajr,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.nextPrayerCode,
    required this.nextPrayerTime,
    required this.cityName,
  });
}