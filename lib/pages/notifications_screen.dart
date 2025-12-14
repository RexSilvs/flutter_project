import 'package:flutter/material.dart';
import 'app_colors.dart'; 
import 'logo_background.dart'; 

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(color: AppColors.textDark),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,
      ),
      body: Stack(
        children: <Widget>[
          // 1. Blurred Logo Background
          const LogoBackground(),

          // 2. Tab and Content Area
          DefaultTabController(
            length: 3, // For the three filter icons (Heart, Smile, maybe a third one)
            child: Column(
              children: <Widget>[
                // Notification Filter Tabs
                TabBar(
                  indicatorColor: AppColors.primary,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.accent,
                  tabs: const [
                    Tab(icon: Icon(Icons.favorite_outline)), // Heart (Likes/Favorites)
                    Tab(icon: Icon(Icons.sentiment_satisfied_alt_outlined)), // Smile (Mentions/Reactions)
                    Tab(icon: Icon(Icons.notifications_active_outlined)), // General
                  ],
                ),
                // Tab Content View
                const Expanded(
                  child: TabBarView(
                    children: [
                      // Likes/Favorites View
                      Center(child: Text('Likes and Favorites Feed', style: TextStyle(color: AppColors.textDark))),
                      // Reactions/Mentions View
                      Center(child: Text('Reactions and Mentions', style: TextStyle(color: AppColors.textDark))),
                      // General Alerts View
                      Center(child: Text('General Alerts', style: TextStyle(color: AppColors.textDark))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}