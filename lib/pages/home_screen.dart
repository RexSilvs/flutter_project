import 'package:flutter/material.dart';
import 'app_colors.dart'; // Assuming app_colors.dart is in the same directory
import 'logo_background.dart'; // Assuming LogoBackground is in lib/widgets

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          // The Blurred Logo Background
          const LogoBackground(), 
          
          // Main Content List
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            children: <Widget>[
              // Greeting/Title
              const Text(
                'Home',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w300,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 20),

              // Repeatable Content Blocks (Cards)
              _buildContentCard(title: 'Main Feature Block 1'),
              const SizedBox(height: 15),
              _buildContentCard(title: 'Recent Activity/Stats'),
              const SizedBox(height: 15),
              _buildContentCard(title: 'Quick Access Tools'),
              const SizedBox(height: 15),
              _buildContentCard(title: 'Footer Information'),
              const SizedBox(height: 15),
              // Ensure bottom bar doesn't cover content
              const SizedBox(height: 80), 
            ],
          ),
        ],
      ),
    );
  }

  // Helper widget for the cream/tan content blocks
  Widget _buildContentCard({required String title}) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      height: 150, // Fixed height to match wireframe style
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.8), // Slightly transparent white card
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.textDark,
            ),
          ),
          const Spacer(),
          const Text('Placeholder content area...'),
        ],
      ),
    );
  }
}