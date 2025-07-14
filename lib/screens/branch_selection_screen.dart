import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/branch_provider.dart';
import 'section_selection_screen.dart';

class BranchSelectionScreen extends StatefulWidget {
  final String selectedYear;

  BranchSelectionScreen({required this.selectedYear});

  @override
  _BranchSelectionScreenState createState() => _BranchSelectionScreenState();
}

class _BranchSelectionScreenState extends State<BranchSelectionScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<BranchProvider>(context, listen: false).loadBranches(widget.selectedYear);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Branch')),
      body: Consumer<BranchProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) return Center(child: CircularProgressIndicator());
          if (provider.error != null) return Center(child: Text('Error: ${provider.error}'));
          if (provider.branches.isEmpty) return Center(child: Text('No branches found'));

          return ListView.builder(
            itemCount: provider.branches.length,
            itemBuilder: (context, index) {
              final branch = provider.branches[index].name;
              return ListTile(
                title: Text(branch),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SectionSelectionScreen(
                        selectedYear: widget.selectedYear,
                        selectedBranch: branch,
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
