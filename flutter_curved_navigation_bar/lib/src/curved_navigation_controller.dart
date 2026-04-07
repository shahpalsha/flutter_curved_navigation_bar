import 'package:flutter/material.dart';

class CurvedNavigationController extends ChangeNotifier {
  int _index;

  CurvedNavigationController({int initialIndex = 0})
      : _index = initialIndex;

  int get index => _index;

  void changeIndex(int value) {
    if (_index != value) {
      _index = value;
      notifyListeners();
    }
  }
}