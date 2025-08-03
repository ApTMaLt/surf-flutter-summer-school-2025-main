import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:surf_places/features/app/theme_provider.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Switch(
      value: themeProvider.themeMode == ThemeMode.dark,
      onChanged: themeProvider.toggleTheme,
    );
  }
}