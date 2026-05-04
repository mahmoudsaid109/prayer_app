part of 'prayer_time_cubit.dart';

abstract class PrayerState {}
class PrayerInitial extends PrayerState {}
class PrayerLoading extends PrayerState {}
class PrayerLoaded extends PrayerState {
  final PrayerDayModel prayerData;
  PrayerLoaded(this.prayerData);
}
class PrayerError extends PrayerState {
  final String message;
  PrayerError(this.message);
}
