import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import '../../../../core/notifications/notification_service.dart';

class ScheduleFastingUseCase {
  final NotificationService notificationService;

  ScheduleFastingUseCase(this.notificationService);

  Future<void> execute({
    required int id,
    required String title,
    required String body,
    required int dayToFast, 
  }) async {
    await notificationService.scheduleNotification(
      id: id,
      title: title,
      body: body,
      scheduledDate: _nextInstanceOfDay(dayToFast),
      channelId: 'fasting_channel_id',
      channelName: 'تنبيهات الصيام',
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime, // تكرار أسبوعي
    );
  }

  tz.TZDateTime _nextInstanceOfDay(int targetDay) {
    tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    // نضبط التنبيه ليكون الساعة 8 مساءً في اليوم الذي يسبق الصيام
    tz.TZDateTime scheduledDate = tz.TZDateTime(tz.local, now.year, now.month, now.day, 20, 0);
    while (scheduledDate.weekday != targetDay) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }
}