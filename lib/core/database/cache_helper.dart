import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  final SharedPreferences sharedPreferences;

  CacheHelper({required this.sharedPreferences});

  // دالة ذكية لحفظ أي نوع من البيانات (Generic)
  Future<bool> saveData({required String key, required dynamic value}) async {
    if (value is String) return await sharedPreferences.setString(key, value);
    if (value is int) return await sharedPreferences.setInt(key, value);
    if (value is bool) return await sharedPreferences.setBool(key, value);
    if (value is double) return await sharedPreferences.setDouble(key, value);
    
    // إذا كان نوع آخر غير مدعوم
    throw Exception("نوع البيانات هذا غير مدعوم للحفظ في SharedPreferences");
  }

  // دالة لجلب البيانات
  dynamic getData({required String key}) {
    return sharedPreferences.get(key);
  }

  // حذف قيمة معينة
  Future<bool> removeData({required String key}) async {
    return await sharedPreferences.remove(key);
  }

  // مسح كل البيانات (مفيدة عند تسجيل الخروج لو كان هناك حساب)
  Future<bool> clearAllData() async {
    return await sharedPreferences.clear();
  }
}