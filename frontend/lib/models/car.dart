class Car {
  final int id;
  final String name;
  final String description;

  const Car({required this.id, required this.name, required this.description});

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      id: json['id'],
      name: json['model'], // Mapping backend 'model' to frontend 'name'
      description: json['description'] ?? '',
    );
  }
}
