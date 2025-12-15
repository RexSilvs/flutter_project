import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Define colors based on the image's aesthetic
  static const Color _primaryColor = Color(0xFFC8AFA5); // A muted, warm tone
  static const Color _backgroundColor = Color(
    0xFFF7F4F0,
  ); // Off-white/light beige
  static const Color _textColor = Color(0xFF383838);

  // A controller is necessary for TextFormField
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Helper method to create the themed text fields
  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword && !_isPasswordVisible,
        style: const TextStyle(color: _textColor),
        decoration: InputDecoration(
          hintText: hintText,
          // ignore: deprecated_member_use
          hintStyle: TextStyle(color: _textColor.withOpacity(0.6)),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15.0,
            horizontal: 20.0,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide.none, // Make it look like a solid box
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                    // ignore: deprecated_member_use
                    color: _textColor.withOpacity(0.7),
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Determine the width of the input area to match the centered design
    final double screenWidth = MediaQuery.of(context).size.width;
    final double inputAreaWidth = screenWidth * 0.75; // Adjust as needed

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 50.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                // 1. Logo and App Name
                Image.asset(
                  'assets/logo.png', // **IMPORTANT: Replace with your actual asset path**
                  height: 280,
                  width: 300,
                ),
                const SizedBox(height: 10),
                const Text(
                  'LIVINGROOM',
                  style: TextStyle(
                    color: _textColor,
                    fontSize: 14,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 50),

                // 2. LOGIN Header
                const Text(
                  'LOGIN',
                  style: TextStyle(
                    color: _textColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                // 3. Input Fields
                SizedBox(
                  width: inputAreaWidth,
                  child: _buildInputField(
                    controller: _emailController,
                    hintText: 'Username or Email',
                  ),
                ),
                SizedBox(
                  width: inputAreaWidth,
                  child: _buildInputField(
                    controller: _passwordController,
                    hintText: 'Password',
                    isPassword: true,
                  ),
                ),
                const SizedBox(height: 10),

                // 4. LOGIN Button
                SizedBox(
                  width: inputAreaWidth,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Add login logic here
                      Navigator.pushReplacementNamed(context, '/main');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'LOGIN',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // 5. SIGNUP Button (Simulating an Outlined/Contrasting Button)
                SizedBox(
                  width: inputAreaWidth,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor:
                          _backgroundColor, // Background same as Scaffold
                      side: const BorderSide(
                        color: _primaryColor,
                        width: 2,
                      ), // Contrasting border
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'SIGNUP',
                      style: TextStyle(
                        color: _primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                // 6. FORGOT PASSWORD Link
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'FORGOT PASSWORD?',
                    style: TextStyle(
                      color: _textColor,
                      fontSize: 14,
                      decoration: TextDecoration.underline,
                      decorationColor: _textColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
