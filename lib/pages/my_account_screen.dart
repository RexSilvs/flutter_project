import 'package:flutter/material.dart';
import 'app_colors.dart'; 
import 'logo_background.dart'; 

class MyAccountScreen extends StatelessWidget {
  const MyAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Account', style: TextStyle(color: AppColors.textDark)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Stack(
        children: <Widget>[
          
          const LogoBackground(), // Blurred Logo Background
         
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 2),
                      color: Colors.white,
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      size: 90,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // Name and Email
                  const Text(
                    'Rolex Silvestre',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'rolivesilvestre@gmail.com',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 50),

                  // LOGOUT Button
                  _buildLogoutButton(context),
                  const SizedBox(height: 20),

                  // Placeholder for other settings/options
                  const Text('Account Settings and options here...'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: 250, // Slightly wider than the wireframe's internal button
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          // Navigate back to the Login Screen (or the initial route)
          Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.0),
          ),
        ),
        child: const Text(
          'LOGOUT',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}