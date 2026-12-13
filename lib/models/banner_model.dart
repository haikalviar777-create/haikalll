import 'package:flutter/material.dart';

class BannerModel {
  final String id;
  final String category;
  final String title;
  final String subtitle;
  final Color startColor;
  final Color endColor;
  final IconData icon;

  const BannerModel({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.startColor,
    required this.endColor,
    required this.icon,
  });

  BannerModel copyWith({
    String? category,
    String? title,
    String? subtitle,
  }) {
    return BannerModel(
      id: id,
      category: category ?? this.category,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      startColor: startColor,
      endColor: endColor,
      icon: icon,
    );
  }
}
