import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/logic/main_provider.dart';
import 'home_screen.dart';
import '../../search/screens/search_screen.dart';
import '../../applications/screens/applications_screen.dart';
import '../../profile/screens/profile_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    
    final List<Widget> screens = [
      const HomeScreen(),
      const SearchScreen(),
      const ApplicationsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: Consumer<MainProvider>(
        builder: (context, provider, child) {
          return IndexedStack(
            index: provider.currentIndex,
            children: screens,
          );
        },
      ),
      bottomNavigationBar: Consumer<MainProvider>(
        builder: (context, provider, child) {
          return BottomNavigationBar(
            currentIndex: provider.currentIndex,
            onTap: (index) => provider.setIndex(index),
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                activeIcon: const Icon(Icons.home),
                label: localizations.home,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.explore_outlined),
                activeIcon: const Icon(Icons.explore),
                label: localizations.explore,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.grid_view_outlined), // Applications icon approximation
                activeIcon: const Icon(Icons.grid_view),
                label: localizations.applications,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.person_outline),
                activeIcon: const Icon(Icons.person),
                label: localizations.profile,
              ),
            ],
          );
        },
      ),
    );
  }
}
