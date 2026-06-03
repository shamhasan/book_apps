import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppFonts {
  static TextStyle get primary => GoogleFonts.poppins();

  static TextStyle get headline => primary.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static TextStyle get titleLarge => primary.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );



  static TextStyle get bodyXL => primary.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );
  static TextStyle get bodyLarge => primary.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );

  static TextStyle get bodyMedium => primary.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );

  static TextStyle get subtitle => primary.copyWith(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: Colors.grey,
  );
}
