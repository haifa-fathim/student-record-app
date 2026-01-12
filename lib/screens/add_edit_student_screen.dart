import 'package:flutter/material.dart';
import '../models/student.dart';
import '../services/hive_service.dart';

class AddEditStudentScreen extends StatefulWidget {
  final Student? student;

  const AddEditStudentScreen({this.student});

  @override
  _AddEditStudentScreenState createState() => _AddEditStudentScreenState();
}

class _AddEditStudentScreenState extends State<AddEditStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _classController = TextEditingController();
  final _addressController = TextEditingController();
  final HiveService _hiveService = HiveService();
  
  String? _imagePath;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _isEditing = widget.student != null;
    
    if (_isEditing) {
      _nameController.text = widget.student!.name;
      _ageController.text = widget.student!.age.toString();
      _classController.text = widget.student!.studentClass;
      _addressController.text = widget.student!.address;
      _imagePath = widget.student!.imagePath;
    }
  }

  Future<void> _pickImage() async {
    setState(() {
      _imagePath = 'assets/placeholder_student.png';
    });
  }

  Future<void> _saveStudent() async {
    if (_formKey.currentState!.validate()) {
      try {
        final student = _isEditing
            ? Student(
                id: widget.student!.id,
                name: _nameController.text.trim(),
                age: int.parse(_ageController.text.trim()),
                studentClass: _classController.text.trim(),
                address: _addressController.text.trim(),
                imagePath: _imagePath,
              )
            : Student.create(
                name: _nameController.text.trim(),
                age: int.parse(_ageController.text.trim()),
                studentClass: _classController.text.trim(),
                address: _addressController.text.trim(),
                imagePath: _imagePath,
              );

        if (_isEditing) {
          await _hiveService.updateStudent(student);
        } else {
          await _hiveService.addStudent(student);
        }

        Navigator.of(context).pop(true);
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEditing ? 'Student updated successfully' : 'Student added successfully',
            ),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving student: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Student' : 'Add Student'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveStudent,
            tooltip: 'Save',
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: Center(
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: _imagePath != null
                        ? AssetImage(_imagePath!)
                        : null,
                    child: _imagePath == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.camera_alt, size: 30),
                              SizedBox(height: 4),
                              Text('Add Photo', style: TextStyle(fontSize: 12)),
                            ],
                          )
                        : null,
                  ),
                ),
              ),
              SizedBox(height: 24),
              
              // Name Field
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Student Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter student name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              
              // Age Field
              TextFormField(
                controller: _ageController,
                decoration: InputDecoration(
                  labelText: 'Age',
                  prefixIcon: Icon(Icons.cake),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter age';
                  }
                  final age = int.tryParse(value);
                  if (age == null || age < 5 || age > 25) {
                    return 'Please enter a valid age (5-25)';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              
              // Class Field
              TextFormField(
                controller: _classController,
                decoration: InputDecoration(
                  labelText: 'Class',
                  prefixIcon: Icon(Icons.school),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter class';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              
              // Address Field
              TextFormField(
                controller: _addressController,
                decoration: InputDecoration(
                  labelText: 'Address',
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter address';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),
              
              // Save Button
              ElevatedButton(
                onPressed: _saveStudent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  _isEditing ? 'Update Student' : 'Add Student',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _classController.dispose();
    _addressController.dispose();
    super.dispose();
  }
}