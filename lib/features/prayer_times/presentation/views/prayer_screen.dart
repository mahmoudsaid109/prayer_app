import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:prayer/core/localization/s.dart';
import 'package:prayer/features/prayer_times/presentation/cubit/prayer_time_cubit.dart';
import 'package:prayer/l10n/app_localizations.dart';
import '../../../../core/utils/responsive_extensions.dart';
// تأكد من مسار الـ Cubit لديك
import '../widgets/prayer_header_card.dart';
import '../widgets/prayer_time_item.dart';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key});

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  @override
  void initState() {
    super.initState();
    // جلب المواقيت تلقائياً عند فتح الشاشة إذا لم يتم جلبها مسبقاً
    context.read<PrayerCubit>().fetchPrayerTimes();
  }

  // دالة مساعدة لتنسيق الوقت (AM/PM) حسب لغة الجهاز
  String _formatTime(DateTime time, String locale) {
    return DateFormat.jm(locale).format(time);
  }

  // دالة لترجمة كود الصلاة القادم من المكتبة
  String _getTranslatedPrayerName(String code, AppLocalizations l10n) {
    switch (code.toLowerCase()) {
      case 'fajr':
        return l10n.fajr;
      case 'dhuhr':
        return l10n.dhuhr;
      case 'asr':
        return l10n.asr;
      case 'maghrib':
        return l10n.maghrib;
      case 'isha':
        return l10n.isha;
      default:
        return l10n.fajr;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context)!;
    final locale = Localizations.localeOf(context).languageCode;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.prayerTimes),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: () => context.read<PrayerCubit>().fetchPrayerTimes(
              forceRefresh: true, // جلب المواقيت مع تحديث الموقع
            ),
          ),
        ],
      ),
      body: BlocBuilder<PrayerCubit, PrayerState>(
        builder: (context, state) {
          if (state is PrayerLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PrayerError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_off,
                      size: 50,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    context.verticalSpace(0.02),
                    Text(state.message, textAlign: TextAlign.center),
                    context.verticalSpace(0.02),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<PrayerCubit>().fetchPrayerTimes(),
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is PrayerLoaded) {
            final data = state.prayerData;
            final activeCode = data.nextPrayerCode.toLowerCase();

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.screenWidthPercentage(0.05),
              ),
              child: Column(
                children: [
                  context.verticalSpace(0.02),

                  // الكارت العلوي
                  PrayerHeaderCard(
                    nextPrayerName: _getTranslatedPrayerName(
                      data.nextPrayerCode,
                      l10n,
                    ),
                    nextPrayerTime: data.nextPrayerTime,
                    locationName: data.cityName,
                  ),

                  context.verticalSpace(0.03),

                  // قائمة الصلوات
                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      children: [
                        PrayerTimeItem(
                          name: l10n.fajr,
                          time: _formatTime(data.fajr, locale),
                          isActive: activeCode == 'fajr',
                        ),
                        PrayerTimeItem(
                          name: l10n.dhuhr,
                          time: _formatTime(data.dhuhr, locale),
                          isActive: activeCode == 'dhuhr',
                        ),
                        PrayerTimeItem(
                          name: l10n.asr,
                          time: _formatTime(data.asr, locale),
                          isActive: activeCode == 'asr',
                        ),
                        PrayerTimeItem(
                          name: l10n.maghrib,
                          time: _formatTime(data.maghrib, locale),
                          isActive: activeCode == 'maghrib',
                        ),
                        PrayerTimeItem(
                          name: l10n.isha,
                          time: _formatTime(data.isha, locale),
                          isActive: activeCode == 'isha',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
