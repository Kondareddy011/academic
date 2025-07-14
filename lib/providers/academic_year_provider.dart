import 'package:flutter/material.dart';
import '../models/academic_year.dart';
import '../services/firebase_data_service.dart';

class AcademicYearProvider with ChangeNotifier {
  final FirebaseDataService dataService;

  AcademicYearProvider({required this.dataService});

  List<AcademicYear> _academicYears = [];
  bool _isLoading = true;
  String? _error;

  List<AcademicYear> get academicYears => _academicYears;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadAcademicYears() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _academicYears = await dataService.fetchAcademicYears();
    } catch (e) {
      _error = e.toString();
      _academicYears = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
