import 'package:get_it/get_it.dart';
import 'package:prayer/core/database/cache_helper.dart';
import 'package:prayer/core/notifications/notification_service.dart';
import 'package:prayer/features/prayer_times/data/repo/prayer_repository.dart';
import 'package:prayer/features/prayer_times/domain/usecase/schedule_prayer_usecase.dart';
import 'package:prayer/features/prayer_times/presentation/cubit/prayer_time_cubit.dart';
import 'package:prayer/features/quran/domain/usecase/schedule_kahf_usecase.dart';
import 'package:prayer/features/reminder/domain/use_cases/schedule_fasting_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;
Future<void> init() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => CacheHelper(sharedPreferences: sl()));
  sl.registerLazySingleton(() => NotificationService());
  // 2. UseCases
  sl.registerLazySingleton(() => SchedulePrayerUseCase(sl()));
  sl.registerLazySingleton(() => ScheduleFastingUseCase(sl()));
  sl.registerLazySingleton(() => ScheduleKahfUseCase(sl()));
  // 3. Repository
  sl.registerLazySingleton<PrayerRepository>(() => PrayerRepository());
  // 4. Cubits
  sl.registerFactory<PrayerCubit>(() => PrayerCubit(sl()));
}
