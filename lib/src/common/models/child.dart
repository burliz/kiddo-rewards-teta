class Child {
  final String id;
  final String name;
  final int age;
  final String avatar; // Asset path or url
  final int stars;

  Child({
    required this.id,
    required this.name,
    required this.age,
    required this.avatar,
    required this.stars,
  });

  Child copyWith({
    String? id,
    String? name,
    int? age,
    String? avatar,
    int? stars,
  }) {
    return Child(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      avatar: avatar ?? this.avatar,
      stars: stars ?? this.stars,
    );
  }
}
