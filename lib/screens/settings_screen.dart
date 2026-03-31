import 'package:flutter/material.dart';

import '../models/app_settings.dart';
import '../models/user_profile.dart';
import '../utils/app_strings.dart';
import '../utils/theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.settings,
    required this.userProfile,
    required this.availableLocations,
    required this.onThemeChanged,
    required this.onLanguageChanged,
    required this.onLocationChanged,
    required this.onLogout,
  });

  final AppSettings settings;
  final UserProfile userProfile;
  final List<String> availableLocations;
  final ValueChanged<bool> onThemeChanged;
  final ValueChanged<AppLanguage> onLanguageChanged;
  final ValueChanged<String> onLocationChanged;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final language = settings.language;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 120),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppTheme.darkNavy,
                  Color(0xFF17314A),
                  AppTheme.primaryGreen,
                ],
              ),
              borderRadius: BorderRadius.circular(34),
            ),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 38,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userProfile.fullName,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        userProfile.email,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${AppStrings.settingsLabel(language)} • ${settings.location}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.accentYellow,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          _SettingsCard(
            title: 'Theme Mode',
            subtitle: 'Switch the full app between light and dark mode.',
            icon: Icons.dark_mode_rounded,
            child: Row(
              children: [
                Expanded(
                  child: _OptionTile(
                    title: 'Light Mode',
                    icon: Icons.light_mode_rounded,
                    isSelected: !settings.isDarkMode,
                    onTap: () => onThemeChanged(false),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _OptionTile(
                    title: 'Dark Mode',
                    icon: Icons.dark_mode_rounded,
                    isSelected: settings.isDarkMode,
                    onTap: () => onThemeChanged(true),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SettingsCard(
            title: 'Language',
            subtitle: 'Choose the app language for major interface labels.',
            icon: Icons.language_rounded,
            child: Column(
              children: AppLanguage.values.map((option) {
                final isSelected = option == settings.language;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => onLanguageChanged(option),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppTheme.primaryGreen.withValues(alpha: 0.12)
                            : AppTheme.elevatedSurfaceColor(context),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected
                              ? AppTheme.primaryGreen
                              : AppTheme.borderColor(context),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected
                                ? Icons.radio_button_checked_rounded
                                : Icons.radio_button_off_rounded,
                            color: isSelected
                                ? AppTheme.primaryGreen
                                : AppTheme.mutedTextColor(context),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              option.label,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          _SettingsCard(
            title: 'Location',
            subtitle:
                'Select your city for future match filtering and display.',
            icon: Icons.location_on_rounded,
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: availableLocations.map((location) {
                final isSelected = settings.location == location;
                return _LocationChip(
                  label: location,
                  isSelected: isSelected,
                  onTap: () => onLocationChanged(location),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          _SettingsCard(
            title: 'Session',
            subtitle: 'Manage your local login session on this device.',
            icon: Icons.logout_rounded,
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onLogout,
                icon: const Icon(Icons.logout_rounded),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.errorRed,
                ),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('Logout'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.child,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppTheme.borderColor(context)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.softShadowColor(context),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: AppTheme.primaryGreen),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.mutedTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryGreen.withValues(alpha: 0.14)
              : AppTheme.elevatedSurfaceColor(context),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? AppTheme.primaryGreen
                : AppTheme.borderColor(context),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? AppTheme.primaryGreen
                  : (isDark ? AppTheme.mutedText : AppTheme.darkNavy),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: isSelected
                      ? AppTheme.primaryGreen
                      : AppTheme.primaryTextColor(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationChip extends StatelessWidget {
  const _LocationChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryGreen
              : AppTheme.elevatedSurfaceColor(context),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? AppTheme.primaryGreen
                : AppTheme.borderColor(context),
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isSelected
                ? Colors.white
                : AppTheme.primaryTextColor(context),
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
