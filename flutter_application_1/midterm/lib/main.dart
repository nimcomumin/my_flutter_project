import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExamInstructionsPage(),
    );
  }
}

class ExamInstructionsPage extends StatelessWidget {
  const ExamInstructionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Column(
            children: [
              const SizedBox(height: 65),

              const Text(
                'East Africa University',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF25236F),
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const SizedBox(height: 45),
              Image.asset("lib/swir/logo.jpg", width: 205, height: 205),

              const SizedBox(height: 45),
              const Text(
                'midterm Exam Instructions',
                style: TextStyle(
                  color: Color(0xFF25236F),
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                '1. Read every question carefully before you answer.\n'
                '2. The exam duration is 2 hours.\n'
                '3. Mobile phones and notes are not allowed.\n'
                '4. Any form of cheating leads to cancellation\n'
                '   of the exam.',
                style: TextStyle(
                  fontSize: 17,
                  height: 1.55,
                  color: Colors.black,
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 68,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196E8),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 45),
            ],
          ),
        
        ),
      ),
    );
  }
}
