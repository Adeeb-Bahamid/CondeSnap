// import 'package:flutter/material.dart';

// class AppTheme {
//   static ThemeData darkTheme = ThemeData(
//     brightness: Brightness.dark,
//     scaffoldBackgroundColor: const Color(0xFF0D1117),
//     primaryColor: const Color(0xFF58A6FF),
//     colorScheme: const ColorScheme.dark(
//       primary: Color(0xFF58A6FF),
//       secondary: Color(0xFFA371F7),
//       background: Color(0xFF0D1117),
//       surface: Color(0xFF161B22),
//       error: Color(0xFFF85149),
//     ),
//     appBarTheme: const AppBarTheme(
//       backgroundColor: Color(0xFF0D1117),
//       elevation: 0,
//       titleTextStyle: TextStyle(
//         color: Color(0xFFC9D1D9),
//         fontSize: 18,
//         fontWeight: FontWeight.bold,
//       ),
//       iconTheme: IconThemeData(color: Color(0xFF8B949E)),
//     ),
//     cardColor: const Color(0xFF161B22),
//     textTheme: const TextTheme(
//       bodyLarge: TextStyle(color: Color(0xFFC9D1D9)),
//       bodyMedium: TextStyle(color: Color(0xFF8B949E)),
//       bodySmall: TextStyle(color: Color(0xFF6E7681)),
//     ),
//     iconTheme: const IconThemeData(
//       color: Color(0xFF8B949E),
//     ),
//     floatingActionButtonTheme: const FloatingActionButtonThemeData(
//       backgroundColor: Color(0xFF58A6FF),
//       foregroundColor: Colors.white,
//     ),
//     inputDecorationTheme: InputDecorationTheme(
//       filled: true,
//       fillColor: const Color(0xFF161B22),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: const BorderSide(color: Color(0xFF30363D)),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: const BorderSide(color: Color(0xFF30363D)),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(10),
//         borderSide: const BorderSide(color: Color(0xFF58A6FF)),
//       ),
//       hintStyle: const TextStyle(color: Color(0xFF8B949E)),
//     ),
//     dividerColor: const Color(0xFF30363D),
//   );
// }
import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: const Color(0xFF5B8CFF),
  scaffoldBackgroundColor: const Color(0xFF0D1117),
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF5B8CFF),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF00C896),
    onSecondary: Color(0xFFFFFFFF),
    surface: Color(0xFF161B22),
    onSurface: Color(0xFFC9D1D9),
    background: Color(0xFF0D1117),
    onBackground: Color(0xFFE6EDF3),
    error: Color(0xFFF85149),
    onError: Color(0xFFFFFFFF),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFFE6EDF3)),
    bodyMedium: TextStyle(color: Color(0xFFC9D1D9)),
    titleLarge: TextStyle(
      color: Color(0xFFFFFFFF),
      fontWeight: FontWeight.bold,
    ),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF161B22),
    elevation: 0,
    iconTheme: IconThemeData(color: Color(0xFF8B949E)),
    titleTextStyle: TextStyle(
      color: Color(0xFFE6EDF3),
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
  cardColor: const Color(0xFF161B22),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF5B8CFF),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF00C896),
    foregroundColor: Colors.white,
  ),
  dividerColor: const Color(0xFF21262D),
  iconTheme: const IconThemeData(
    color: Color(0xFF8B949E),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF161B22),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color(0xFF30363D)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color(0xFF30363D)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color(0xFF5B8CFF)),
    ),
  ),
);
