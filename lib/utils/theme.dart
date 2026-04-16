import 'package:flutter/material.dart';

class AppTheme {
  // Your original Python app colors
  static const Color primaryColor = Color(0xFFCC1A66); // The vibrant pink/purple
  static const Color secondaryColor = Colors.teal;
  
  // NEW: The specific soft grey needed for Neumorphic 3D shadows
  static const Color backgroundColor = Color(0xFFE0E5EC); 
  static const Color cardColor = Colors.white;

  // We set up Material 3 to make everything look modern and smooth
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundColor, // Forces the whole app to use the grey
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        secondary: secondaryColor,
        background: backgroundColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      // We keep this standard input theme here just as a fallback, 
      // even though we are using our custom NeumorphicInput widget now!
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
      ),
    );
  }
}