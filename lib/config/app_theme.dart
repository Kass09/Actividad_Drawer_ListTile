import 'package:flutter/material.dart';

const Color  _customColor = Color(0xFFddddd);
const List<Color> _colorThemes = [
  _customColor,
  Colors.teal,
  Colors.yellow,
  Colors.red,
  Colors.orange,
  Colors.pinkAccent
];

class AppTheme {
  final int selectedColor;

  AppTheme({required this.selectedColor}):assert(selectedColor < _colorThemes.length, 'El valor debe estar ente 0 y ${_colorThemes.length - 1}');
  ThemeData theme(){
    return ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: _colorThemes[selectedColor]
    );
  }
}
