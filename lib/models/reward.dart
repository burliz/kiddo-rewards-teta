import 'package:uuid/uuid.dart';

class Reward {
  final String id;
  final String childId;
  final String title;
  final int cost;

  Reward({
    String? id,
    required this.childId,
    required this.title,
    required this.cost,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toJson() => {
    'id': id,
    'childId': childId,
    'title': title,
    'cost': cost,
  };

  factory Reward.fromJson(Map<String, dynamic> json) => Reward(
    id: json['id'],
    childId: json['childId'],
    title: json['title'],
    cost: json['cost'],
  );
}
