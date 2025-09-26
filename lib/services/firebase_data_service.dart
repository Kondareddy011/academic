import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../models/academic_year.dart';
import '../../../models/branch.dart';
import '../../../models/section.dart';
import '../../../models/student.dart';

class FirebaseDataService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Validates and sanitizes input to prevent injection attacks
  String _sanitizeInput(String input) {
    if (input.isEmpty) {
      throw ArgumentError('Input cannot be empty');
    }
    // Remove potentially dangerous characters and limit length
    final sanitized = input.replaceAll(RegExp(r'[^\w\-\.\ ]'), '').trim();
    if (sanitized.isEmpty) {
      throw ArgumentError('Input contains only invalid characters');
    }
    if (sanitized.length > 100) {
      throw ArgumentError('Input too long (max 100 characters)');
    }
    return sanitized;
  }

  Future<List<AcademicYear>> fetchAcademicYears() async {
    final snapshot = await _firestore.collection('academicYears').get();
    return snapshot.docs.map((doc) => AcademicYear(year: doc.id)).toList();
  }

  Future<List<Branch>> fetchBranches(String academicYear) async {
    final sanitizedYear = _sanitizeInput(academicYear);
    final snapshot = await _firestore
        .collection('academicYears')
        .doc(sanitizedYear)
        .collection('branches')
        .get();
    return snapshot.docs.map((doc) => Branch(name: doc.id)).toList();
  }

  Future<List<Section>> fetchSections(String academicYear, String branch) async {
    final sanitizedYear = _sanitizeInput(academicYear);
    final sanitizedBranch = _sanitizeInput(branch);
    final snapshot = await _firestore
        .collection('academicYears')
        .doc(sanitizedYear)
        .collection('branches')
        .doc(sanitizedBranch)
        .collection('sections')
        .get();
    return snapshot.docs.map((doc) => Section(name: doc.id)).toList();
  }

  Future<List<Student>> fetchStudents(String academicYear, String branch, String section) async {
    final sanitizedYear = _sanitizeInput(academicYear);
    final sanitizedBranch = _sanitizeInput(branch);
    final sanitizedSection = _sanitizeInput(section);
    
    final snapshot = await _firestore
        .collection('academicYears')
        .doc(sanitizedYear)
        .collection('branches')
        .doc(sanitizedBranch)
        .collection('sections')
        .doc(sanitizedSection)
        .collection('students')
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      return Student(
        name: data['name'] ?? '',
        rollNumber: data['rollNumber'] ?? '',
        parentMobile: data['parentMobile'] ?? '',
        studentMobile: data['studentMobile'] ?? '',
      );
    }).toList();
  }
}
