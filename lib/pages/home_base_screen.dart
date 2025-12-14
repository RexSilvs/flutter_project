import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'home_screen.dart';        // Need to create this
import 'notifications_screen.dart'; // Need to create this
import 'my_account_screen.dart';   // Need to create this

class HomeBaseScreen extends StatefulWidget {
  const HomeBaseScreen({super.key});

  @override
  State<HomeBaseScreen> createState() => _HomeBaseScreenState();
}

class _HomeBaseScreenState extends State<HomeBaseScreen> {
  int _selectedIndex = 0;

  // List of the screens to be displayed in the body
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),         // Corresponds to your "Home" frame
    NotificationsScreen(),  // Corresponds to your "Notifications" screen
    MyAccountScreen(),      // Corresponds to your "My Account" screen
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The currently selected screen is shown here
      body: _widgetOptions.elementAt(_selectedIndex), 
      
      // The bottom bar widget
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary, // Highlight selected icon with your accent color
        unselectedItemColor: AppColors.accent,
        backgroundColor: Colors.white,
        onTap: _onItemTapped,
      ),
    );
  }
}