import 'package:flutter/material.dart';
import 'pages/login_screen.dart';
import 'pages/home_base_screen.dart'; // Handles Home, Notifications, Account tabs
import 'pages/app_colors.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home Seek',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: AppColors.background,
      ),
      initialRoute: '/',
      routes: {
        // Initial route: The Login Screen
        '/': (context) => const LoginScreen(), 
        // Main content route: The screen with the Bottom Navigation Bar
        '/main': (context) => const HomeBaseScreen(), 
      },
    );
  }
}