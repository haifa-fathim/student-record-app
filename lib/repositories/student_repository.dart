import '../models/student.dart';
import '../services/hive_service.dart';

class StudentRepository {
  final HiveService _hiveService = HiveService();

  void addStudent(Student student) async {
    await _hiveService.addStudent(student);
  }

  Student? getStudent(String id) {
    return _hiveService.getStudent(id);
  }

  List<Student> getAllStudents() {
    return _hiveService.getAllStudents();
  }

  Future<void> updateStudent(Student student) async {
    await _hiveService.updateStudent(student);
  }

  Future<void> deleteStudent(String id) async {
    await _hiveService.deleteStudent(id);
  }

  List<Student> searchStudents(String query) {
    return _hiveService.searchStudents(query);
  }

  List<Student> getStudentsByClass(String className) {
    final allStudents = getAllStudents();
    return allStudents.where((student) => student.studentClass == className).toList();
  }

  int getStudentCount() {
    return getAllStudents().length;
  }
}