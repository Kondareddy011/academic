import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../models/student.dart';
import 'student_detail_screen.dart';

class StudentListScreen extends StatefulWidget {
  final String selectedYear;
  final String selectedBranch;
  final String selectedSection;

  StudentListScreen({
    required this.selectedYear,
    required this.selectedBranch,
    required this.selectedSection,
  });

  @override
  // ignore: library_private_types_in_public_api
  _StudentListScreenState createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<StudentProvider>(context, listen: false).loadStudents(
      widget.selectedYear,
      widget.selectedBranch,
      widget.selectedSection,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Students in ${widget.selectedSection}')),
      body: Consumer<StudentProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) return Center(child: CircularProgressIndicator());
          if (provider.error != null) return Center(child: Text('Error: ${provider.error}'));
          if (provider.students.isEmpty) return Center(child: Text('No students found'));

          return ListView.builder(
            itemCount: provider.students.length,
            itemBuilder: (context, index) {
              final Student student = provider.students[index];
              return ListTile(
                title: Text(student.name),
                subtitle: Text('Roll No: ${student.rollNumber}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StudentDetailScreen(student: student),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
