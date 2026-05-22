import 'package:flutter/material.dart';

class AppTheme {
  static const Color pinkDark = Color(0xFFF88891);     
  static const Color pinkMedium = Color(0xFFFDB5BA);   
  static const Color pinkLight = Color(0xFFFDE1E3);    
  static const Color pinkLightest = Color(0xFFFEF1F1); 
  static const Color white = Colors.white;
  static const Color textDark = Color(0xFF2D2D2D);     
  static const Color textGrey = Color(0xFF757575);

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: pinkDark,
      scaffoldBackgroundColor: white, 
      appBarTheme: const AppBarTheme(
        backgroundColor: white,
        foregroundColor: textDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textDark),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: pinkDark,
          foregroundColor: white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: pinkLightest.withOpacity(0.3),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: pinkLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: pinkLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: pinkDark, width: 1.5),
        ),
        labelStyle: const TextStyle(color: textGrey),
      ),
    );
  }
}