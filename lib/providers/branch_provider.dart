import 'package:flutter/material.dart';
import '../models/branch.dart';
import '../services/firebase_data_service.dart';

class BranchProvider with ChangeNotifier {
  final FirebaseDataService dataService;

  BranchProvider({required this.dataService});

  List<Branch> _branches = [];
  bool _isLoading = false;
  String? _error;

  List<Branch> get branches => _branches;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadBranches(String academicYear) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _branches = await dataService.fetchBranches(academicYear);
    } catch (e) {
      _error = e.toString();
      _branches = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
