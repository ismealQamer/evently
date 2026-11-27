import 'package:evently/core/config/app_config.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/ui/foreget_password/foreget_password_screen.dart';
import 'package:evently/ui/home/home_screen.dart';
import 'package:evently/ui/login/login_screen.dart';
import 'package:evently/ui/setup/setup_splash.dart';
import 'package:evently/ui/signup/signup_scrren.dart';
import 'package:evently/ui/splash/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  var theme = sharedPreferences.getBool("theme") ?? true
      ? ThemeMode.light
      : ThemeMode.dark;

  var locale = sharedPreferences.getString("locale") ?? "en";
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppConfig(locale, theme),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<AppConfig>(
      builder: (context, Provider, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: Provider.lightAppColors,
        darkTheme: Provider.darkAppColors,
        themeMode: Provider.themeMode,
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale(Provider.locale),
        routes: {
          SplashScreen.routeName: (_) => SplashScreen(),
          SetupSplash.routeName: (_) => SetupSplash(),
          LoginScreen.routeName: (_) => LoginScreen(),
          SignupScrren.routeName: (_) => SignupScrren(),
          ForegetPasswordScreen.routeName: (_) => ForegetPasswordScreen(),
          HomeScreen.routeName: (_) => HomeScreen(),
        },
        initialRoute: SplashScreen.routeName,
      ),
    );
  }
}
