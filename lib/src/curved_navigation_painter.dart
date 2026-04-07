import 'package:flutter/material.dart';

class CurvedNavigationPainter extends CustomPainter {
  final Color color;

  CurvedNavigationPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();

    path.moveTo(0, 25);

    path.quadraticBezierTo(
      size.width * 0.10,
      0,
      size.width * 0.20,
      0,
    );

    path.lineTo(size.width * 0.80, 0);

    path.quadraticBezierTo(
      size.width * 0.90,
      0,
      size.width,
      25,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawShadow(path, Colors.black26, 10, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}