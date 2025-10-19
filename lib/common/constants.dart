import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class kContsants {
  static ThemeData ktheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color.fromARGB(255, 150, 71, 0),
      brightness: Brightness.dark,
    ),
    textTheme: GoogleFonts.latoTextTheme(),
  );
}
