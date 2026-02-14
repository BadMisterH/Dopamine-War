import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dopamine_war/core/theme/app_colors.dart';
import 'package:dopamine_war/l10n/app_localizations.dart';
import 'package:dopamine_war/features/settings/domain/entities/app_settings.dart';
import 'package:dopamine_war/features/settings/presentation/providers/settings_provider.dart';
import 'package:dopamine_war/features/settings/presentation/widgets/settings_tile.dart';
import 'package:dopamine_war/features/settings/presentation/widgets/language_selector.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: settingsAsync.when(
        data: (settings) => _buildContent(context, ref, settings, l10n),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text(l10n.errorMessage(error.toString()))),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    AppSettings settings,
    AppLocalizations l10n,
  ) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          l10n.settings.toUpperCase(),
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 24),
        _buildSection(
          context,
          l10n.language.toUpperCase(),
          [
            LanguageSelector(
              currentLanguage: settings.language,
              onLanguageChanged: (language) {
                ref.read(settingsProvider.notifier).updateLanguage(language);
              },
            ),
          ],
        ),
        const SizedBox(height: 32),
        _buildSection(
          context,
          'APP SETTINGS',
          [
            SettingsTile(
              title: l10n.notifications,
              icon: Icons.notifications_outlined,
              trailing: Switch(
                value: settings.notificationsEnabled,
                onChanged: (_) {
                  ref.read(settingsProvider.notifier).toggleNotifications();
                },
              ),
            ),
            const SizedBox(height: 12),
            SettingsTile(
              title: l10n.sound,
              icon: Icons.volume_up_outlined,
              trailing: Switch(
                value: settings.soundEnabled,
                onChanged: (_) {
                  ref.read(settingsProvider.notifier).toggleSound();
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiary,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
          ),
        ),
        ...children,
      ],
    );
  }
}
