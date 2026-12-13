import 'package:flutter/material.dart';

class ServiceMenuModel {
  final String id;
  final String title;
  final String shortDesc;
  final String requirements;
  final String estimatedTime;
  final IconData icon;
  final bool isComplaint;

  const ServiceMenuModel({
    required this.id,
    required this.title,
    required this.shortDesc,
    required this.requirements,
    required this.estimatedTime,
    required this.icon,
    this.isComplaint = false,
  });
}
