import 'package:ayurscan_app/data/providers/language_provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/services/notification_storage.dart';
import 'package:ayurscan_app/l10n/app_localizations.dart';
import 'package:ayurscan_app/l10n/l10n.dart';
import 'package:ayurscan_app/presentation/screens/home/widgets/notification.dart';
import 'package:ayurscan_app/services/firebase_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/screens/splash/splash_controller.dart';
import 'presentation/screens/auth/sign_in_screen.dart';

import 'presentation/navigation/bottom_navigation.dart';

final navigatorKey = GlobalKey<NavigatorState>();
 
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseApi().initNotification();
  
  // Configure Firestore settings
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
    cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => SplashController()),
      ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ChangeNotifierProvider(create: (_) => NotificationStorage()),
    ],
    child: Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        return MaterialApp(
          title: 'AyurScan',
          debugShowCheckedModeBanner: false,
          locale: languageProvider.currentLocale,

          localeResolutionCallback: (locale, supportedLocales) {
            for (var supportedLocale in supportedLocales) {
              if (supportedLocale.languageCode == locale?.languageCode) {
                return supportedLocale;
              }
            }
            return supportedLocales.first;
          },

          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: L10n.all,

          theme: themeProvider.currentTheme,

          home: ChangeNotifierProvider(
            create: (_) => SplashController(),
            child: SplashScreen(),
          ),
          routes: {
            '/signin': (context) => const SignInScreen(),
            '/home': (context) => const MainPage(),
            '/notification_screen': (context) => const NotificationScreen(),
          },
        );
      },
    ),
    );
  }
}


