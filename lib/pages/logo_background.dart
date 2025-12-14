import 'package:flutter/material.dart';
import 'dart:ui'; // Required for ImageFilter

class LogoBackground extends StatelessWidget {
  const LogoBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        const Positioned.fill(
          child: Center(
            child: Opacity(
              opacity: 0.1,
              child: Icon(
                Icons.home_outlined, 
                size: 350, 
                color: Colors.black, 
              ),
            ),
          ),
        ),


        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 5.0,
              sigmaY: 5.0, 
            ),
            
            child: Container(
              color: Colors.transparent, 
            ),
          ),
        ),
      ],
    );
  }
}