import 'package:evently/core/config/app_config.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForegetPasswordScreen extends StatelessWidget {
  static const String routeName = "/foreget-password";
  const ForegetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(locale.forgetPasswordTitle),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16,
            children: [
              Image.asset(
                "assets/images/change-setting-${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
              ),
              TextField(
                decoration: InputDecoration(
                  hint: Text(locale.enterEmail),
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              FilledButton(
                onPressed: () {
                  // todo login
                },
                child: Text(locale.resetPassword),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
