import 'package:flutter/material.dart';

import '../models/app_settings.dart';
import '../utils/app_strings.dart';

class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.homeScreen,
    required this.createMatchScreen,
    required this.myActivityScreen,
    required this.settingsScreen,
    required this.language,
  });

  final Widget homeScreen;
  final Widget createMatchScreen;
  final Widget myActivityScreen;
  final Widget settingsScreen;
  final AppLanguage language;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      widget.homeScreen,
      widget.createMatchScreen,
      widget.myActivityScreen,
      widget.settingsScreen,
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: AppStrings.homeLabel(widget.language),
          ),
          NavigationDestination(
            icon: const Icon(Icons.add_circle_outline_rounded),
            selectedIcon: const Icon(Icons.add_circle_rounded),
            label: AppStrings.createMatchLabel(widget.language),
          ),
          NavigationDestination(
            icon: const Icon(Icons.track_changes_outlined),
            selectedIcon: const Icon(Icons.track_changes_rounded),
            label: AppStrings.myActivityLabel(widget.language),
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings_rounded),
            label: AppStrings.settingsLabel(widget.language),
          ),
        ],
      ),
    );
  }
}
