import 'package:flutter/material.dart';
import '../models/student.dart';
import '../services/firebase_data_service.dart';

class StudentProvider with ChangeNotifier {
  final FirebaseDataService dataService;

  StudentProvider({required this.dataService});

  List<Student> _students = [];
  bool _isLoading = false;
  String? _error;

  List<Student> get students => _students;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadStudents(String academicYear, String branch, String section) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _students = await dataService.fetchStudents(academicYear, branch, section);
    } catch (e) {
      _error = e.toString();
      _students = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
