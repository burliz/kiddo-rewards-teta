import 'package:uuid/uuid.dart';

class Task {
  final String id;
  final String childId;
  final String title;
  final int points;
  final bool isCompleted;

  Task({
    String? id,
    required this.childId,
    required this.title,
    required this.points,
    this.isCompleted = false,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toJson() => {
    'id': id,
    'childId': childId,
    'title': title,
    'points': points,
    'isCompleted': isCompleted,
  };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    childId: json['childId'],
    title: json['title'],
    points: json['points'],
    isCompleted: json['isCompleted'] ?? false,
  );

  Task copyWith({bool? isCompleted}) {
    return Task(
      id: id,
      childId: childId,
      title: title,
      points: points,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
