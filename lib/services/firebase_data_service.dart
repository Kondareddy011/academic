import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../models/academic_year.dart';
import '../../../models/branch.dart';
import '../../../models/section.dart';
import '../../../models/student.dart';

class FirebaseDataService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<AcademicYear>> fetchAcademicYears() async {
    final snapshot = await _firestore.collection('academicYears').get();
    return snapshot.docs.map((doc) => AcademicYear(year: doc.id)).toList();
  }

  Future<List<Branch>> fetchBranches(String academicYear) async {
    final snapshot = await _firestore
        .collection('academicYears')
        .doc(academicYear)
        .collection('branches')
        .get();
    return snapshot.docs.map((doc) => Branch(name: doc.id)).toList();
  }

  Future<List<Section>> fetchSections(String academicYear, String branch) async {
    final snapshot = await _firestore
        .collection('academicYears')
        .doc(academicYear)
        .collection('branches')
        .doc(branch)
        .collection('sections')
        .get();
    return snapshot.docs.map((doc) => Section(name: doc.id)).toList();
  }

  Future<List<Student>> fetchStudents(String academicYear, String branch, String section) async {
    final snapshot = await _firestore
        .collection('academicYears')
        .doc(academicYear)
        .collection('branches')
        .doc(branch)
        .collection('sections')
        .doc(section)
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
