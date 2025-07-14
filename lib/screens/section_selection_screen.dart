import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/section_provider.dart';
import 'student_list_screen.dart';

class SectionSelectionScreen extends StatefulWidget {
  final String selectedYear;
  final String selectedBranch;

  SectionSelectionScreen({
    required this.selectedYear,
    required this.selectedBranch,
  });

  @override
  _SectionSelectionScreenState createState() => _SectionSelectionScreenState();
}

class _SectionSelectionScreenState extends State<SectionSelectionScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<SectionProvider>(context, listen: false)
        .loadSections(widget.selectedYear, widget.selectedBranch);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Section')),
      body: Consumer<SectionProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) return Center(child: CircularProgressIndicator());
          if (provider.error != null) return Center(child: Text('Error: ${provider.error}'));
          if (provider.sections.isEmpty) return Center(child: Text('No sections found'));

          return ListView.builder(
            itemCount: provider.sections.length,
            itemBuilder: (context, index) {
              final section = provider.sections[index].name;
              return ListTile(
                title: Text(section),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StudentListScreen(
                        selectedYear: widget.selectedYear,
                        selectedBranch: widget.selectedBranch,
                        selectedSection: section,
                      ),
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
