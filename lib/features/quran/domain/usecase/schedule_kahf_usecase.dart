import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import '../../../../core/notifications/notification_service.dart';

class ScheduleKahfUseCase {
  final NotificationService notificationService;

  ScheduleKahfUseCase(this.notificationService);

  // 🚀 أضفنا المتغيرات هنا لتستقبل النصوص المترجمة
  Future<void> execute({
    required String title,
    required String body,
  }) async {
    await notificationService.scheduleNotification(
      id: 999, // نترك الـ ID ثابتاً لأن تنبيه الكهف واحد ولا نريد تكراره
      title: title,
      body: body,
      scheduledDate: _nextInstanceOfFriday(9, 0), // الجمعة الساعة 9:00 صباحاً
      channelId: 'kahf_channel_id',
      channelName: 'تنبيهات الجمعة', // اسم القناة يظهر في إعدادات الهاتف فقط
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  tz.TZDateTime _nextInstanceOfFriday(int hour, int minute) {
    tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    
    while (scheduledDate.weekday != DateTime.friday) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 7));
    }
    return scheduledDate;
  }
}