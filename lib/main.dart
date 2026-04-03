import 'package:flutter/material.dart';

import 'lessons/state_and_jank/lesson_1_screen.dart';

void main() {
  runApp(const CourseExamplesApp());
}

class CourseExamplesApp extends StatelessWidget {
  const CourseExamplesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Performance Lab',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0B7285),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7FAFC),
      ),
      home: const ExamplesHomeScreen(),
    );
  }
}

class ExamplesHomeScreen extends StatelessWidget {
  const ExamplesHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Performance Lab'),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F6F8), Color(0xFFF7FAFC)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 0,
                color: Colors.white.withValues(alpha: 0.9),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Choose a lesson. All current examples are grouped under Lesson 1.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                icon: const Icon(Icons.menu_book_outlined),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  textStyle: const TextStyle(fontWeight: FontWeight.w700),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const Lesson1Screen(),
                    ),
                  );
                },
                label: const Text('Lesson 1: State and Jank Examples'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
