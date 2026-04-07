import 'package:flutter/material.dart';

class CurvedNavigationAnimation {
  final Duration duration;
  final Curve curve;

  const CurvedNavigationAnimation({
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
  });
}