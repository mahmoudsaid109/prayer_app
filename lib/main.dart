import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:prayer/core/localization/l10n.dart';
import 'package:prayer/core/notifications/notification_service.dart';
import 'package:prayer/core/routes/app_routes.dart';
import 'package:prayer/core/theme/app_theme.dart';
import 'package:prayer/features/layout/presentation/views/main_layout_screen.dart';
import 'injection_container.dart' as di;
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
// تهيئة المحرك الأساسي فقط (لطلب الصلاحيات وإعداد المنطقة الزمنية)
  await di.sl<NotificationService>().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.splash,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      locale: const Locale('ar'),
      supportedLocales: L10n.all,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const MainLayoutScreen(),
    );
  }
}
