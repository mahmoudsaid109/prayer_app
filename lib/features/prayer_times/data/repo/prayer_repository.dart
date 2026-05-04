import 'package:adhan/adhan.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:prayer/features/prayer_times/domain/entity/prayer_day_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrayerRepository {
  Future<PrayerDayModel> getPrayerData({bool forceRefresh = false}) async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. محاولة قراءة الموقع من الذاكرة (الكاش)
    double? lat = prefs.getDouble('cached_lat');
    double? lng = prefs.getDouble('cached_lng');
    String cityName = prefs.getString('cached_city') ?? "موقعي الحالي";

    // 2. إذا كان الكاش فارغاً، أو طلب المستخدم تحديث الموقع يدوياً (سفر مثلاً)
    if (lat == null || lng == null || forceRefresh) {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) throw Exception("يرجى تفعيل خدمة الموقع (GPS)");

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) throw Exception("تم رفض الصلاحية");
      }

      final position = await Geolocator.getCurrentPosition();
      lat = position.latitude;
      lng = position.longitude;

      try {
        final placemarks = await placemarkFromCoordinates(lat, lng);
        if (placemarks.isNotEmpty) {
          cityName = placemarks.first.locality ?? placemarks.first.administrativeArea ?? "موقعي الحالي";
        }
      } catch (_) {}

      // 🔥 حفظ الموقع الجديد في الكاش للمرات القادمة
      await prefs.setDouble('cached_lat', lat);
      await prefs.setDouble('cached_lng', lng);
      await prefs.setString('cached_city', cityName);
    }

    // 3. الحساب الفوري (Instant Calculation) بناءً على الإحداثيات (سواء من الكاش أو GPS)
    final coordinates = Coordinates(lat, lng);
    final params = CalculationMethod.egyptian.getParameters();
    final prayerTimes = PrayerTimes.today(coordinates, params);

    final next = prayerTimes.nextPrayer();
    final nextTime = prayerTimes.timeForPrayer(next) ?? prayerTimes.fajr.add(const Duration(days: 1));

    return PrayerDayModel(
      fajr: prayerTimes.fajr,
      dhuhr: prayerTimes.dhuhr,
      asr: prayerTimes.asr,
      maghrib: prayerTimes.maghrib,
      isha: prayerTimes.isha,
      nextPrayerCode: next.name,
      nextPrayerTime: nextTime,
      cityName: cityName,
    );
  }
}