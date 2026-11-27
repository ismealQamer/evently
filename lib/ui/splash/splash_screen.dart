import 'package:evently/core/config/app_config.dart';
import 'package:evently/ui/home/home_screen.dart';
import 'package:evently/ui/setup/setup_splash.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = "/splash";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      User? user = FirebaseAuth.instance.currentUser;
      Navigator.pushReplacementNamed(
        // ignore: use_build_context_synchronously
        context,
       user==null? SetupSplash.routeName:HomeScreen.routeName,
      );
    });
  }

  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Image.asset(
                  "assets/images/app_logo_${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
                  width: MediaQuery.sizeOf(context).width * 0.6,
                ),
              ),
            ),
            Image.asset(
              "assets/images/app_branding_${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
              width: MediaQuery.sizeOf(context).width * 0.5,
            ),
          ],
        ),
      ),
    );
  }
}
