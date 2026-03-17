class Student {
  final String name;
  final String id;

  Student({required this.name, required this.id});

  String get displayInfo => '$name - $id';
}
