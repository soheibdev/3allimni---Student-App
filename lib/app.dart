import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_router.dart';

/// Root widget — configures MaterialApp with RTL, theme, and routing.
class AllimniApp extends StatelessWidget {
  const AllimniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'عَلِّمْني',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // Force RTL
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      initialRoute: AppRouter.splash,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
