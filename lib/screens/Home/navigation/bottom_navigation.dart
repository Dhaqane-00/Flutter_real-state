import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import '../../../theme/theme_provider.dart';
import '../../../models/navigation_item.dart';
import '../home_screen.dart';
import '../../search/search_screen.dart';
import '../../favorites/favorites_screen.dart';
import '../../profile/profile_screen.dart';

class BottomNavigation extends StatefulWidget {
  final ThemeProvider themeProvider;

  const BottomNavigation({super.key, required this.themeProvider});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Define navigation items in build method to access widget.themeProvider
    final navigationItems = [
      NavigationItem(
        icon: FIcons.house,
        label: 'Home',
        screen: HomeScreen(themeProvider: widget.themeProvider),
      ),
      NavigationItem(
        icon: FIcons.search,
        label: 'Search',
        screen: const SearchScreen(),
      ),
      NavigationItem(
        icon: FIcons.heart,
        label: 'Favorites',
        screen: const FavoritesScreen(),
      ),
      NavigationItem(
        icon: FIcons.user,
        label: 'Profile',
        screen: ProfileScreen(themeProvider: widget.themeProvider),
      ),
    ];

    return FScaffold(
      child: Column(
        children: [
          Expanded(child: navigationItems[_currentIndex].screen),
          FBottomNavigationBar(
            index: _currentIndex,
            onChange: (index) => setState(() => _currentIndex = index),
            children: navigationItems
                .map(
                  (item) => FBottomNavigationBarItem(
                    icon: Icon(item.icon),
                    label: Text(item.label),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
