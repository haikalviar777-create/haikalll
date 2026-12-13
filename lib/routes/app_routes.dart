import 'package:flutter/material.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String letterForm = '/letter-form';
  static const String tracking = '/tracking';
  static const String complaint = '/complaint';
  static const String newsList = '/news';
  static const String profile = '/profile';
  static const String admin = '/admin';

  static PageRoute<T> smoothRoute<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 240),
    );
  }
}
