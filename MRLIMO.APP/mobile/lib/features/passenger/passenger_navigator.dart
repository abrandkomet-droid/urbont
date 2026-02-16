import 'package:flutter/material.dart';
import '../passenger/home/passenger_home_screen.dart';
import '../passenger/trips/trips_screen.dart';
import '../passenger/messages/messages_screen.dart';
import '../passenger/support/support_screen.dart';
import '../passenger/profile/profile_screen.dart';
import '../../shared/widgets/passenger_bottom_nav_bar.dart';

class PassengerNavigator extends StatefulWidget {
  const PassengerNavigator({super.key});
  
  @override
  State<PassengerNavigator> createState() => _PassengerNavigatorState();
}

class _PassengerNavigatorState extends State<PassengerNavigator> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = [
    const PassengerHomeScreen(),
    const TripsScreen(),
    const MessagesScreen(),
    const SupportScreen(),
    const ProfileScreen(),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: PassengerBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
