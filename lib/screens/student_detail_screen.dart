import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/student.dart';

class StudentDetailScreen extends StatelessWidget {
  final Student student;

  StudentDetailScreen({required this.student});

  void _makePhoneCall(String phoneNumber, BuildContext context) async {
    // Validate phone number
    if (phoneNumber.isEmpty) {
      _showErrorSnackBar(context, 'Phone number is not available');
      return;
    }
    
    // Basic phone number validation (digits, +, -, spaces, parentheses)
    final phoneRegex = RegExp(r'^[\+]?[0-9\-\(\)\s]{10,15}$');
    if (!phoneRegex.hasMatch(phoneNumber.replaceAll(' ', ''))) {
      _showErrorSnackBar(context, 'Invalid phone number format');
      return;
    }

    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        _showErrorSnackBar(context, 'Cannot make phone calls on this device');
      }
    } catch (e) {
      _showErrorSnackBar(context, 'Failed to initiate phone call: ${e.toString()}');
    }
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
      ),
    );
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
              onPressed: () => _makePhoneCall(student.parentMobile, context),
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              icon: Icon(Icons.call),
              label: Text('Call Student'),
              onPressed: () => _makePhoneCall(student.studentMobile, context),
            ),
          ],
        ),
      ),
    );
  }
}
