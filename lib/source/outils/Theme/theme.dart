import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class appTheme{
  static ThemeData lightTheme = ThemeData(
      brightness: Brightness.light,
      textTheme: TextTheme(
      headline2: GoogleFonts.montserrat(
       color: Colors.black87,

  ),
  )
  );
  static ThemeData darkTheme = ThemeData(
      brightness: Brightness.dark,);
}