import 'package:hive/hive.dart';

part 'student.g.dart';

@HiveType(typeId: 0)
class Student {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final int age;

  @HiveField(3)
  final String studentClass;

  @HiveField(4)
  final String address;

  @HiveField(5)
  final String? imagePath;

  Student({
    required this.id,
    required this.name,
    required this.age,
    required this.studentClass,
    required this.address,
    this.imagePath,
  });

  Student.create({
    required this.name,
    required this.age,
    required this.studentClass,
    required this.address,
    this.imagePath,
  }) : id = DateTime.now().millisecondsSinceEpoch.toString();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'class': studentClass,
      'address': address,
      'imagePath': imagePath,
    };
  }
}