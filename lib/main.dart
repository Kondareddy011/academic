import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart' show DefaultFirebaseOptions;
import 'firebase_options.dart';
import 'providers/academic_year_provider.dart';
import 'providers/branch_provider.dart';
import 'providers/section_provider.dart';
import 'providers/student_provider.dart';
import 'screens/academic_year_selection_screen.dart';
import 'services/firebase_data_service.dart'; // We'll create this

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final dataService = FirebaseDataService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AcademicYearProvider(dataService: dataService)),
        ChangeNotifierProvider(create: (_) => BranchProvider(dataService: dataService)),
        ChangeNotifierProvider(create: (_) => SectionProvider(dataService: dataService)),
        ChangeNotifierProvider(create: (_) => StudentProvider(dataService: dataService)),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Directory',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: AcademicYearSelectionScreen(),
    );
  }
}
