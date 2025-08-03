import 'package:flutter/material.dart';
import 'package:surf_places/assets/strings/app_strings.dart';
import 'package:provider/provider.dart';
import 'package:surf_places/features/app/theme_provider.dart';
import 'package:surf_places/features/onboarding/di/onboarding_dependencies.dart';
import 'package:surf_places/features/onboarding/ui/screens/onboarding_screen.dart';
import 'package:surf_places/uikit/themes/colors/app_color_theme.dart';
import 'package:surf_places/uikit/themes/text/app_text_theme.dart';

class SettingsScreen extends StatelessWidget {

  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorTheme = AppColorTheme.of(context);
    final textTheme = AppTextTheme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:  Text(AppStrings.settingsTitle, style: textTheme.title.copyWith(color: colorTheme.textPrimary)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Переключатель темы
            _ThemeSwitchTile(),

            const SizedBox(height: 6),

            // Кнопка для повторного просмотра онбординга
            _TutorialButton(),
          ],
        ),
      ),
    );
  }
}

class _ThemeSwitchTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Card(
      child: ListTile(
        title: const Text(AppStrings.darkTheme),
        trailing: Switch(
          value: isDarkMode,
          onChanged: (value) {
            themeProvider.toggleTheme(value);
          },
        ),
      ),
    );
  }
}

class _TutorialButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: const Text(AppStrings.watchTutorial),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MultiProvider(
                providers: OnboardingDependencies.providers(),
                child: const OnboardingScreen(),
              ),
            ),
          );
        },
      ),
    );
  }
}