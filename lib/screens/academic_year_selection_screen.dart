import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/academic_year_provider.dart';
import 'branch_selection_screen.dart';

class AcademicYearSelectionScreen extends StatefulWidget {
  @override
  _AcademicYearSelectionScreenState createState() => _AcademicYearSelectionScreenState();
}

class _AcademicYearSelectionScreenState extends State<AcademicYearSelectionScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<AcademicYearProvider>(context, listen: false).loadAcademicYears();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Academic Year')),
      body: Consumer<AcademicYearProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) return Center(child: CircularProgressIndicator());
          if (provider.error != null) return Center(child: Text('Error: ${provider.error}'));
          if (provider.academicYears.isEmpty) return Center(child: Text('No academic years found'));

          return ListView.builder(
            itemCount: provider.academicYears.length,
            itemBuilder: (context, index) {
              final year = provider.academicYears[index].year;
              return ListTile(
                title: Text(year),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BranchSelectionScreen(selectedYear: year),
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
