import 'package:flutter/material.dart';
import 'google_sheet_webview.dart';

class DutyDataLoginPage extends StatefulWidget {
  const DutyDataLoginPage({super.key});

  @override
  State<DutyDataLoginPage> createState() => _DutyDataLoginPageState();
}

class _DutyDataLoginPageState extends State<DutyDataLoginPage> {
  final TextEditingController _emailController = TextEditingController();

  final List<String> acceptedEmails = [
    'brooklynoke1@gmail.com'
  ];

  void _submit() {
    final email = _emailController.text.trim().toLowerCase();
    if (acceptedEmails.contains(email)) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const GoogleSheetWebView(
            url:
                'https://docs.google.com/spreadsheets/d/your-sheet-id-here/edit?usp=sharing',
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email not authorized'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Duty Data Login')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Enter your email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
