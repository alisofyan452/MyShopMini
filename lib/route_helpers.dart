import 'package:flutter/material.dart';

Route createRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween(begin: 0.0, end: 1.0);
      final fade = animation.drive(tween);
      return FadeTransition(opacity: fade, child: child);
    },
    transitionDuration: const Duration(milliseconds: 350),
  );
}
