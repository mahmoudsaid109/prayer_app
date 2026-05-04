import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prayer/features/prayer_times/data/repo/prayer_repository.dart';
import 'package:prayer/features/prayer_times/domain/entity/prayer_day_entity.dart';

part 'prayer_time_state.dart';

class PrayerCubit extends Cubit<PrayerState> {
  final PrayerRepository repository;

  PrayerCubit(this.repository) : super(PrayerInitial());

  // 🔥 أضفنا forceRefresh هنا
  Future<void> fetchPrayerTimes({bool forceRefresh = false}) async {
    emit(PrayerLoading());
    try {
      final data = await repository.getPrayerData(forceRefresh: forceRefresh);
      emit(PrayerLoaded(data));
    } catch (e) {
      emit(PrayerError(e.toString()));
    }
  }
}