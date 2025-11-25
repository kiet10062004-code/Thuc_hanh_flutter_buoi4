class Student {
  final String id;
  final String name;
  final String className;

  Student({required this.id, required this.name, required this.className});

  factory Student.fromMap(Map<String, dynamic> map, String id) {
    return Student(
      id: id,
      name: map['name'] ?? '',
      className: map['className'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'className': className};
  }
}
