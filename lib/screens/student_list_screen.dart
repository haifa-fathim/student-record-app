import 'package:flutter/material.dart';
import '../models/student.dart';
import 'student_detail_screen.dart';
import 'add_edit_student_screen.dart';
import '../services/hive_service.dart';

class StudentListScreen extends StatefulWidget {
  final List<Student> students;
  final VoidCallback onStudentUpdated;

  const StudentListScreen({
    required this.students,
    required this.onStudentUpdated,
  });

  @override
  _StudentListScreenState createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final HiveService _hiveService = HiveService();
  List<Student> _filteredStudents = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredStudents = widget.students;
  }

  void _searchStudents(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredStudents = widget.students;
      } else {
        _filteredStudents = _hiveService.searchStudents(query);
      }
    });
  }

  Future<void> _editStudent(Student student) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditStudentScreen(student: student),
      ),
    );
    
    if (result == true) {
      widget.onStudentUpdated();
      _searchStudents(_searchQuery); // Refresh filtered list
    }
  }

  Future<void> _deleteStudent(Student student) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Student'),
        content: Text('Are you sure you want to delete ${student.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _hiveService.deleteStudent(student.id);
      widget.onStudentUpdated();
      _searchStudents(_searchQuery); // Refresh filtered list
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Student deleted successfully'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _viewStudentDetails(Student student) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudentDetailScreen(student: student),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Students'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              onChanged: _searchStudents,
              decoration: InputDecoration(
                labelText: 'Search by name, class, or address',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear),
                        onPressed: () => _searchStudents(''),
                      )
                    : null,
              ),
            ),
          ),
          Expanded(
            child: _filteredStudents.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.school_outlined,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'No students found',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                        if (_searchQuery.isNotEmpty)
                          TextButton(
                            onPressed: () => _searchStudents(''),
                            child: Text('Clear search'),
                          ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredStudents.length,
                    itemBuilder: (context, index) {
                      final student = _filteredStudents[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.blue[100],
                          backgroundImage: student.imagePath != null
                              ? AssetImage(student.imagePath!)
                              : null,
                          child: student.imagePath == null
                              ? Icon(Icons.person, color: Colors.blue)
                              : null,
                        ),
                        title: Text(
                          student.name,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('Class: ${student.studentClass}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _editStudent(student),
                              tooltip: 'Edit',
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteStudent(student),
                              tooltip: 'Delete',
                            ),
                          ],
                        ),
                        onTap: () => _viewStudentDetails(student),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}