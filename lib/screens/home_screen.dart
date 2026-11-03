import 'package:flutter/material.dart';

const _purple = Color(0xFF4F378B);
const _lavender = Color(0xFFE9DDFF);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Home', style: TextStyle(fontSize: 32, color: _purple, )),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: _lavender,
                  child: Icon(Icons.person_outline, color: _purple),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: IconButton(
        iconSize: 56,
        icon: const Icon(Icons.add_circle_outline),
        onPressed: () {
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        indicatorColor: const Color.fromARGB(255, 121, 32, 172),
        backgroundColor: Colors.white,
        onDestinationSelected: (i) {
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.timer_outlined), label: 'Sessions'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Analytics'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}