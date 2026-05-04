import 'package:timezone/timezone.dart' as tz;
import '../../../../core/notifications/notification_service.dart';

class SchedulePrayerUseCase {
  final NotificationService notificationService;

  SchedulePrayerUseCase(this.notificationService);

  Future<void> execute({
    required int id,
    required String title, 
    required String body,  
    required DateTime scheduledTime,
  }) async {
    if (scheduledTime.isBefore(DateTime.now())) return;

    await notificationService.scheduleNotification(
      id: id,
      title: title,
      body: body,
      scheduledDate: tz.TZDateTime.from(scheduledTime, tz.local),
      channelId: 'prayer_channel_id',
      channelName: 'مواقيت الصلاة', 
      channelDescription: 'تنبيهات الأذان ومواقيت الصلاة اليومية',
      sound: 'adhan', 
    );
  }
}