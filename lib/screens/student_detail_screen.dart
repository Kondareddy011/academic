import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/student.dart';

class StudentDetailScreen extends StatelessWidget {
  final Student student;

  StudentDetailScreen({required this.student});

  void _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      // You can show a snackbar or dialog here
      print('Could not launch $phoneNumber');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(student.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${student.name}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Roll Number: ${student.rollNumber}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Parent Mobile: ${student.parentMobile}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 8),
            Text('Student Mobile: ${student.studentMobile}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.call),
              label: Text('Call Parent'),
              onPressed: () => _makePhoneCall(student.parentMobile),
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              icon: Icon(Icons.call),
              label: Text('Call Student'),
              onPressed: () => _makePhoneCall(student.studentMobile),
            ),
          ],
        ),
      ),
    );
  }
}
