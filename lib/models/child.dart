import 'package:uuid/uuid.dart';

class Child {
  final String id;
  final String name;
  final int age;
  final int avatarIndex;
  final int points;

  Child({
    String? id,
    required this.name,
    required this.age,
    required this.avatarIndex,
    this.points = 0,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'age': age,
    'avatarIndex': avatarIndex,
    'points': points,
  };

  factory Child.fromJson(Map<String, dynamic> json) => Child(
    id: json['id'],
    name: json['name'],
    age: json['age'],
    avatarIndex: json['avatarIndex'],
    points: json['points'] ?? 0,
  );
  
  Child copyWith({String? name, int? age, int? avatarIndex, int? points}) {
    return Child(
      id: id,
      name: name ?? this.name,
      age: age ?? this.age,
      avatarIndex: avatarIndex ?? this.avatarIndex,
      points: points ?? this.points,
    );
  }
}
