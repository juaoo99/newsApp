import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newas/presentation/home/views/home_page.dart';
import 'package:newas/presentation/home/views/profile.dart';
import 'package:newas/presentation/home/views/searche_page.dart';

enum _SelectedTab { home, search, profile }

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  var _selectedTab = _SelectedTab.home;

  void _handleIndexChanged(int i) {
    setState(() {
      _selectedTab = _SelectedTab.values[i];
    });
  }

  Widget _buildBody() {
    switch (_selectedTab) {
      case _SelectedTab.home:
        return const HomePage();
      case _SelectedTab.search:
        return const SearchPage();
      case _SelectedTab.profile:
        return const ProfilePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      extendBody: true,
      body: _buildBody(),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                height: 64,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.2), width: 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(0, CupertinoIcons.house_fill, CupertinoIcons.house, null),
                    _buildNavItem(1, CupertinoIcons.search, CupertinoIcons.search, null),
                    _buildNavItem(2, CupertinoIcons.list_bullet_indent, CupertinoIcons.list_bullet_indent, null),
                   ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData selectedIcon, IconData unselectedIcon, String? badgeLabel) {
    final isSelected = _SelectedTab.values.indexOf(_selectedTab) == index;
    final colorScheme = Theme.of(context).colorScheme;

    Color activeColor = colorScheme.inversePrimary;
    //if (index == 1 && isSelected) activeColor = Colors.blueAccent;

    return GestureDetector(
      onTap: () => _handleIndexChanged(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 50,
        width: 50,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              isSelected ? selectedIcon : unselectedIcon,
              color: isSelected ? activeColor : Colors.white,
              size: 24,
            ),
            if (badgeLabel != null)
              Positioned(
                top: 6,
                right: 4,
                child: Badge(
                  backgroundColor: Colors.red,
                  label: Text(
                    badgeLabel,
                    style: const TextStyle(fontSize: 9, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
