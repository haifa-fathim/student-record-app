import 'package:hive/hive.dart';
import '../models/student.dart';

class HiveService {
  static final HiveService _instance = HiveService._internal();
  factory HiveService() => _instance;
  
  HiveService._internal();
  
  Box<Student> get studentBox => Hive.box<Student>('students');

  Future<void> addStudent(Student student) async {
    await studentBox.put(student.id, student);
  }

  Student? getStudent(String id) {
    return studentBox.get(id);
  }

  List<Student> getAllStudents() {
    return studentBox.values.toList();
  }

  Future<void> updateStudent(Student student) async {
    await studentBox.put(student.id, student);
  }

  Future<void> deleteStudent(String id) async {
    await studentBox.delete(id);
  }

  List<Student> searchStudents(String query) {
    final allStudents = getAllStudents();
    return allStudents.where((student) =>
      student.name.toLowerCase().contains(query.toLowerCase()) ||
      student.studentClass.toLowerCase().contains(query.toLowerCase()) ||
      student.address.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}