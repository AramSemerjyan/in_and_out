import 'package:flutter/material.dart';

class CardWindowClipper extends CustomClipper<Path> {
  const CardWindowClipper();

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;

    final p = Path()
      ..moveTo(0, 25)
      ..lineTo(w - w / 2, 25)
      ..lineTo(w - w / 2 + 20, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h - 20)
      ..arcToPoint(
        Offset(w - 20, h),
        radius: Radius.circular(20),
        clockwise: true,
      )
      ..lineTo(w - w / 2 - 30, h)
      ..lineTo(w - w / 2 - 50, h - 25)
      ..lineTo(0, h - 25)
      ..close();

    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
