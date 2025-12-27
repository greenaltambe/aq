import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key, required this.switchScreen});

  final void Function() switchScreen;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Welcome to anime quotes app!',
          style: GoogleFonts.notoSans(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade50,
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: switchScreen,
          icon: Icon(Icons.next_plan, color: Colors.blue.shade50),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade700,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
          label: Text(
            'Get Started',
            style: GoogleFonts.notoSans(color: Colors.blue.shade50),
          ),
        ),
      ],
    );
  }
}
