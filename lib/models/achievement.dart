import 'package:flutter/material.dart';

class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.requiredCoins,
    this.unlocked = false,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final int requiredCoins;
  final bool unlocked;

  Achievement copyWith({bool? unlocked}) {
    return Achievement(
      id: id,
      title: title,
      description: description,
      icon: icon,
      requiredCoins: requiredCoins,
      unlocked: unlocked ?? this.unlocked,
    );
  }
}
