import 'package:flutter/material.dart';

class BoxColorModel {
  bool isBlue;

  BoxColorModel({this.isBlue = true});

  Color get currentColor => isBlue ? Colors.blue : Colors.red;

  void toggleColor() {
    isBlue = !isBlue;
  }
}
