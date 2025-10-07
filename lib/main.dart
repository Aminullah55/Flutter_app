import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'routes/app_router.dart';
import 'providers/app_store.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppStore(),
      child: Consumer<AppStore>(
        builder: (context, appStore, _) {
          return MaterialApp.router(
            title: 'کتابخانه عصر',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primaryColor: const Color(0xFFFF8C00),
              scaffoldBackgroundColor: const Color(0xFFF9FAFB),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFFFF8C00),
                primary: const Color(0xFFFF8C00),
              ),
              // fontFamily: 'Vazirmatn', // Commented out - font files not found
              appBarTheme: const AppBarTheme(
                backgroundColor: Colors.white,
                foregroundColor: Color(0xFF1F2937),
                elevation: 0,
              ),
            ),
            darkTheme: ThemeData.dark().copyWith(
              primaryColor: const Color(0xFFFF8C00),
              colorScheme: ColorScheme.dark(
                primary: const Color(0xFFFF8C00),
                secondary: const Color(0xFFFF8C00),
              ),
              // fontFamily: 'Vazirmatn', // Commented out - font files not found
            ),
            themeMode: appStore.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('fa', ''), // Persian
              Locale('en', ''), // English
            ],
            locale: Locale(appStore.language, ''),
            // Add RTL support
            builder: (context, child) {
              return Directionality(
                textDirection: appStore.language == 'fa' 
                    ? TextDirection.rtl 
                    : TextDirection.ltr,
                child: child!,
              );
            },
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}