import 'package:evently/core/config/app_config.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/ui/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SetupSplash extends StatefulWidget {
  static const String routeName = "/setup";
  const SetupSplash({super.key});

  @override
  State<SetupSplash> createState() => _SetupSplashState();
}

class _SetupSplashState extends State<SetupSplash> {
  late AppConfig provider;
  @override
  Widget build(BuildContext context) {
    provider = Provider.of<AppConfig>(context);
    final locale = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Center(
                child: Image.asset(
                  "assets/images/app_logo_${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
                  width: MediaQuery.sizeOf(context).width * 0.4,
                ),
              ),
              Expanded(
                child: Image.asset(
                  "assets/images/setup_image_${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
                ),
              ),
              Text(
                locale.personalizeExperienceTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                locale.personalizeExperienceDescription,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Row(
                spacing: 8,
                children: [
                  Text(
                    locale.language,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Spacer(),
                  _buildOptionChip(
                    provider.locale == 'en',
                    () {
                      provider.changeLocale('en');
                    },
                    Text(
                      locale.english,
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: _getChipColor(provider.locale == 'en'),
                      ),
                    ),
                  ),
                  _buildOptionChip(
                    provider.locale == 'ar',
                    () {
                      provider.changeLocale('ar');
                    },
                    Text(
                      locale.arabic,
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: _getChipColor(provider.locale == 'ar'),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 8,
                children: [
                  Text(
                    locale.theme,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Spacer(),
                  _buildOptionChip(provider.themeMode == ThemeMode.light, () {
                    provider.changeTheme(ThemeMode.light);
                  }, Icon(Icons.light_mode, color: _getChipColor(true))),
                  _buildOptionChip(provider.themeMode == ThemeMode.dark, () {
                    provider.changeTheme(ThemeMode.dark);
                  }, Icon(Icons.dark_mode, color: _getChipColor(false))),
                ],
              ),
              FilledButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    LoginScreen.routeName,
                  );
                },
                child: Text(locale.letsStart),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getChipColor(bool isSelected) {
    var provider = Provider.of<AppConfig>(context);
    return provider.themeMode == ThemeMode.light
        ? isSelected
              ? LightAppColors().inputscolor
              : LightAppColors().maincolor
        : DarkAppColors().maintextcolor;
  }

  Widget _buildOptionChip(bool isSelected, Function onPress, Widget child) {
    return InkWell(
      onTap: () {
        onPress();
      },
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            width: 1,
            color: Theme.of(context).colorScheme.primary,
          ),
          color: isSelected ? Theme.of(context).colorScheme.primary : null,
        ),
        child: child,
      ),
    );
  }
}
