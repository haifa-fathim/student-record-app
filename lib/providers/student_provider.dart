import 'package:flutter/foundation.dart';
import '../models/student.dart';
import '../repositories/student_repository.dart';

class StudentProvider with ChangeNotifier {
  final StudentRepository _studentRepository = StudentRepository();
  List<Student> _students = [];
  List<Student> _filteredStudents = [];
  bool _isLoading = false;
  String _searchQuery = '';

  List<Student> get students => _students;
  List<Student> get filteredStudents => _filteredStudents;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;

  StudentProvider() {
    loadStudents();
  }

  Future<void> loadStudents() async {
    _isLoading = true;
    notifyListeners();

    try {
      _students = _studentRepository.getAllStudents();
      _filteredStudents = _students;
    } catch (error) {
      if (kDebugMode) {
        print('Error loading students: $error');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addStudent(Student student) async {
    try {
      await _studentRepository.addStudent(student);
      await loadStudents(); 
    } catch (error) {
      if (kDebugMode) {
        print('Error adding student: $error');
      }
      rethrow;
    }
  }

  Future<void> updateStudent(Student student) async {
    try {
      await _studentRepository.updateStudent(student);
      await loadStudents(); 
    } catch (error) {
      if (kDebugMode) {
        print('Error updating student: $error');
      }
      rethrow;
    }
  }

  Future<void> deleteStudent(String id) async {
    try {
      await _studentRepository.deleteStudent(id);
      await loadStudents(); 
    } catch (error) {
      if (kDebugMode) {
        print('Error deleting student: $error');
      }
      rethrow;
    }
  }

  void searchStudents(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      _filteredStudents = _students;
    } else {
      _filteredStudents = _studentRepository.searchStudents(query);
    }
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _filteredStudents = _students;
    notifyListeners();
  }

  List<Student> getStudentsByClass(String className) {
    return _studentRepository.getStudentsByClass(className);
  }

  int get studentCount => _students.length;

  Student? getStudentById(String id) {
    return _studentRepository.getStudent(id);
  }
}