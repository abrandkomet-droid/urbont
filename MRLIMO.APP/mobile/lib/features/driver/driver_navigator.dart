import 'package:flutter/material.dart';
import '../../shared/widgets/driver_bottom_nav_bar.dart';
import 'home/driver_home_screen.dart';
import 'earnings/earnings_screen.dart';
import 'academy/academy_screen.dart';
import 'profile/driver_profile_screen.dart';

class DriverNavigator extends StatefulWidget {
  const DriverNavigator({super.key});
  
  @override
  State<DriverNavigator> createState() => _DriverNavigatorState();
}

class _DriverNavigatorState extends State<DriverNavigator> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = const [
    DriverHomeScreen(),
    Center(child: Text('Rides Screen (TODO)')), // TODO: Create rides list screen
    EarningsScreen(),
    AcademyScreen(),
    DriverProfileScreen(),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: DriverBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
