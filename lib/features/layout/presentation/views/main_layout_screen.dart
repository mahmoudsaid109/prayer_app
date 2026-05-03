import 'package:flutter/material.dart';
import 'package:prayer/core/localization/s.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const Center(child: Text('صفحة الصلاة')),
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
