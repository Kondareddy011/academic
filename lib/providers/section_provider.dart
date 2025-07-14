import 'package:flutter/material.dart';
import '../models/section.dart';
import '../services/firebase_data_service.dart';

class SectionProvider with ChangeNotifier {
  final FirebaseDataService dataService;

  SectionProvider({required this.dataService});

  List<Section> _sections = [];
  bool _isLoading = false;
  String? _error;

  List<Section> get sections => _sections;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadSections(String academicYear, String branch) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _sections = await dataService.fetchSections(academicYear, branch);
    } catch (e) {
      _error = e.toString();
      _sections = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
