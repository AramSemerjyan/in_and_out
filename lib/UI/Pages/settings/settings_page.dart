import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/locale_notifier.dart';
import '../../../app/theme_notifier.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../utils/app_styles.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final themeNotifier = context.watch<ThemeNotifier>();
    final localeNotifier = context.watch<LocaleNotifier>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.themeLabel, style: AppStyles.settingsSectionTitle),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colorScheme.surface.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: colorScheme.outline.withValues(alpha: 0.22),
                ),
              ),
              child: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.light,
                    icon: const Icon(Icons.light_mode),
                    label: Text(l10n.themeLight),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.dark,
                    icon: const Icon(Icons.dark_mode),
                    label: Text(l10n.themeDark),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.system,
                    icon: const Icon(Icons.brightness_auto),
                    label: Text(l10n.themeSystem),
                  ),
                ],
                selected: <ThemeMode>{themeNotifier.themeMode},
                onSelectionChanged: (selection) {
                  if (selection.isNotEmpty) {
                    themeNotifier.setThemeMode(selection.first);
                  }
                },
              ),
            ),
            const SizedBox(height: 24),
            Text(l10n.languageLabel, style: AppStyles.settingsSectionTitle),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colorScheme.surface.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: colorScheme.outline.withValues(alpha: 0.22),
                ),
              ),
              child: SegmentedButton<Locale>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment<Locale>(
                    value: const Locale('en'),
                    icon: const Icon(Icons.language),
                    label: Text(l10n.languageEnglish),
                  ),
                  ButtonSegment<Locale>(
                    value: const Locale('ru'),
                    icon: const Icon(Icons.language),
                    label: Text(l10n.languageRussian),
                  ),
                ],
                selected: <Locale>{localeNotifier.locale},
                onSelectionChanged: (selection) {
                  if (selection.isNotEmpty) {
                    localeNotifier.setLocale(selection.first);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
