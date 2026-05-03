import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final ThemeData droneDarkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  
  // Deep charcoal background
  scaffoldBackgroundColor: const Color(0x121212),
  
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF00E5FF),      // Electric Cyan
    onPrimary: Color(0xFF121212),    // Dark text on bright buttons
    secondary: Color(0xFF757575),    // Tactical Gray
    surface: Color(0xFF1E1E1E),      // Lighter gray for cards/panels
    error: Color(0xFFFF3D00),        // Safety Orange
  ),

  // Customizing the Text Theme
  textTheme: TextTheme(
    // Used for the "Start" button and major labels
    displayMedium: GoogleFonts.orbitron(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      letterSpacing: 2.0,
      color: const Color(0xFF00E5FF),
    ),
    // Perfect for your T, P, R, Y values
    bodyLarge: GoogleFonts.shareTechMono(
      fontSize: 18,
      color: Colors.white,
      letterSpacing: 1.2,
    ),
    // Used for small labels like "T" or "P"
    labelSmall: GoogleFonts.rajdhani(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF757575),
    ),
  ),

  // Styling the Start Button
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF00E5FF),
      foregroundColor: const Color(0x121212),
      textStyle: GoogleFonts.orbitron(fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 10,
      shadowColor: const Color(0xFF00E5FF).withAlpha(127),
    ),
  ),
);

final ThemeData droneLightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  
  // Clean off-white background
  scaffoldBackgroundColor: const Color(0xFFF8F9FA),
  
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF2B5797),      // Deep Slate Blue
    onPrimary: Colors.white,
    secondary: Color(0xFF6C757D),    // Muted Industrial Gray
    surface: Colors.white,
    error: Color(0xFFD32F2F),        // Standard Alert Red
  ),

  textTheme: TextTheme(
    displayMedium: GoogleFonts.orbitron(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      letterSpacing: 2.0,
      color: const Color(0xFF2B5797),
    ),
    bodyLarge: GoogleFonts.shareTechMono(
      fontSize: 18,
      color: const Color(0xFF212529), // Near-black for readability
      letterSpacing: 1.2,
    ),
    labelSmall: GoogleFonts.rajdhani(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF6C757D),
    ),
  ),
);