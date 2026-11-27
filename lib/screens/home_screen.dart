import 'package:aim_track/colors.dart';
import 'package:aim_track/screens/nav_bar_components/analytics.dart';
import 'package:aim_track/screens/nav_bar_components/home.dart';
import 'package:aim_track/screens/nav_bar_components/profile.dart';
import 'package:aim_track/screens/nav_bar_components/sessions.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  final _pages = [Home(), Sessions(), Analytics(), Profile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(index: _index, children: _pages),
      // floatingActionButton: IconButton(
      //   iconSize: 56,
      //   color: AppColors.purple,
      //   icon: const Icon(Icons.add_circle_outline),
      //   onPressed: () {},
      // ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.lavender,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.purple : AppColors.textMuted,
          );
        }),
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: AppColors.textMuted),
            selectedIcon: Icon(Icons.home, color: AppColors.purple),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.timer_outlined, color: AppColors.textMuted),
            selectedIcon: Icon(Icons.timer, color: AppColors.purple),
            label: 'Sessions',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined, color: AppColors.textMuted),
            selectedIcon: Icon(Icons.bar_chart, color: AppColors.purple),
            label: 'Analytics',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline, color: AppColors.textMuted),
            selectedIcon: Icon(Icons.person, color: AppColors.purple),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}