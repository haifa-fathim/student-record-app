import 'package:flutter/material.dart';
import '../services/hive_service.dart';
import '../services/shared_prefs_service.dart'; // Add this import
import '../models/student.dart';
import 'student_list_screen.dart';
import 'student_detail_screen.dart';
import 'add_edit_student_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HiveService _hiveService = HiveService();
  final SharedPrefsService _prefsService = SharedPrefsService(); // Add this
  List<Student> _students = [];
  List<Student> _filteredStudents = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  void _loadStudents() {
    setState(() {
      _students = _hiveService.getAllStudents();
      _filteredStudents = _students;
    });
  }

  void _searchStudents(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredStudents = _students;
      } else {
        _filteredStudents = _hiveService.searchStudents(query);
      }
    });
  }

  Future<void> _addStudent() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddEditStudentScreen()),
    );
    
    if (result == true) {
      _loadStudents();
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

  void _viewAllStudents() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudentListScreen(
          students: _students,
          onStudentUpdated: _loadStudents,
        ),
      ),
    );
  }

  Future<void> _logout() async {
    await _prefsService.setLoginStatus(false);
        Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Records'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: const Color.fromARGB(221, 213, 83, 83)),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              onChanged: _searchStudents,
              decoration: InputDecoration(
                labelText: 'Search Students',
                prefixIcon: Icon(Icons.search, color: Colors.black87),
                border: OutlineInputBorder(),
                labelStyle: TextStyle(color: Colors.black87),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: Colors.black87),
                        onPressed: () => _searchStudents(''),
                      )
                    : null,
              ),
              style: TextStyle(color: Colors.black87),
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
                            child: Text('Clear search', style: TextStyle(color: Colors.blue)),
                          ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: EdgeInsets.all(16),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: _filteredStudents.length,
                    itemBuilder: (context, index) {
                      final student = _filteredStudents[index];
                      return StudentCard(
                        student: student,
                        onTap: () => _viewStudentDetails(student),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _viewAllStudents,
            heroTag: 'view_all',
            child: Icon(Icons.list_outlined, color: Colors.white),
            backgroundColor: Colors.black87,
            tooltip: 'View All Students',
          ),
          SizedBox(height: 16),
          FloatingActionButton(
            onPressed: _addStudent,
            heroTag: 'add_student',
            child: Icon(Icons.add, color: Colors.white),
            backgroundColor: Colors.black87,
            tooltip: 'Add Student',
          ),
        ],
      ),
    );
  }
}

class StudentCard extends StatelessWidget {
  final Student student;
  final VoidCallback onTap;

  const StudentCard({
    required this.student,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
                ),
                child: student.imagePath != null
                    ? Image.asset(
                        student.imagePath!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.person_outlined,
                            size: 50,
                            color: Colors.grey,
                          );
                        },
                      )
                    : Icon(
                        Icons.person_outlined,
                        size: 50,
                        color: Colors.grey,
                      ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      student.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Class: ${student.studentClass}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}