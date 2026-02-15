import 'package:flutter/material.dart';
import '../../../app/theme_notifier.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Theme',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Radio<ThemeMode>(
                  value: ThemeMode.system,
                  groupValue: themeNotifier.themeMode,
                  onChanged: (mode) => themeNotifier.setThemeMode(mode!),
                ),
                const Text('System'),
                Radio<ThemeMode>(
                  value: ThemeMode.light,
                  groupValue: themeNotifier.themeMode,
                  onChanged: (mode) => themeNotifier.setThemeMode(mode!),
                ),
                const Text('Light'),
                Radio<ThemeMode>(
                  value: ThemeMode.dark,
                  groupValue: themeNotifier.themeMode,
                  onChanged: (mode) => themeNotifier.setThemeMode(mode!),
                ),
                const Text('Dark'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
