import 'package:flutter/material.dart'; // For IconData

class Task {
  final String id;
  final String title;
  final int stars;
  final bool isCompleted;
  final String iconName; // Store icon name to map to IconData

  Task({
    required this.id,
    required this.title,
    required this.stars,
    this.isCompleted = false,
    required this.iconName,
  });

  Task copyWith({
    String? id,
    String? title,
    int? stars,
    bool? isCompleted,
    String? iconName,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      stars: stars ?? this.stars,
      isCompleted: isCompleted ?? this.isCompleted,
      iconName: iconName ?? this.iconName,
    );
  }
}