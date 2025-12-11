// lib/main_screen.dart
import 'package:flutter/material.dart';
import 'second_screen.dart';
import 'third_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Main Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Базовая навигация
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SecondScreen()),
                );
              },
              child: const Text('→ Push to Second (MaterialPageRoute)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Named routes
                Navigator.pushNamed(context, '/second');
              },
              child: const Text('→ PushNamed to Second'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // GoRouter (доступен через BuildContext)
                if (context.mounted) {
                  context.push('/third');
                }
              },
              child: const Text('→ GoRouter to Third'),
            ),
          ],
        ),
      ),
    );
  }
}