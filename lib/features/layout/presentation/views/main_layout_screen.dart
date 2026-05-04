import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prayer/core/localization/s.dart';
import 'package:prayer/features/prayer_times/presentation/cubit/prayer_time_cubit.dart';
import 'package:prayer/features/prayer_times/presentation/views/prayer_screen.dart';
import 'package:prayer/features/quran/domain/usecase/schedule_kahf_usecase.dart';
import 'package:prayer/features/reminder/domain/use_cases/schedule_fasting_usecase.dart';

import '../../../../injection_container.dart' as di;

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = 0;

  // سنقوم بالجدولة هنا في أول فتح للتطبيق
  @override
  void initState() {
    super.initState();
    // نستخدم addPostFrameCallback لضمان أن الـ context قد اكتمل بناؤه
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduleAutomaticReminders();
    });
  }

 void _scheduleAutomaticReminders() {
   final lang = S.of(context)!;
    // 1. تنبيه سورة الكهف
    di.sl<ScheduleKahfUseCase>().execute(
      title: lang.kahfTitle,
      body: lang.kahfBody,
    );

    // 2. تنبيه صيام الإثنين (1 يعبر عن يوم الإثنين في DateTime)
    di.sl<ScheduleFastingUseCase>().execute(
      id: 801,
      title: 'صيام الإثنين 🌙', 
      body: 'تُعرض الأعمال يوم الإثنين والخميس، فأحب أن يُعرض عملي وأنا صائم.',
      dayToFast: DateTime.monday, 
    );

    // 3. تنبيه صيام الخميس (4 يعبر عن يوم الخميس)
    di.sl<ScheduleFastingUseCase>().execute(
      id: 804,
      title: 'صيام الخميس 🌙', 
      body: 'غداً الخميس، لا تنسَ نية الصيام لتنال الأجر.',
      dayToFast: DateTime.thursday,
    );
  }

  final List<Widget> _screens = [
    BlocProvider(
      create: (_) => di.sl<PrayerCubit>(),
      child: const PrayerScreen(),
    ),
    const Center(child: Text('صفحة القرآن')),
    const Center(child: Text('صفحة الأذكار')),
    const Center(child: Text('الإعدادات')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.access_time),
            label: S.of(context)!.prayerTimes,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.menu_book),
            label: S.of(context)!.quran,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.ads_click),
            label: S.of(context)!.azkar,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: S.of(context)!.settings,
          ),
        ],
      ),
    );
  }
}
