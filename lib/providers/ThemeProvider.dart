import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDarkMode = false;

  //Getter
  bool get isDarkMode => _isDarkMode;

  //Methods

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }


ThemeData get currentTheme {
    return _isDarkMode
        ? ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
        primary: Color(0xFF006400), // dark green
        secondary: Color(0xFF00FF00), // bright green accent
      )
        )
        : ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color.fromARGB(255, 14, 116, 14), // dark green
              secondary: Color(0xFF00FF00),
            ),
          );
  }
}