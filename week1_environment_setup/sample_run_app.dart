// Week 1 - Environment Setup
// File 2: sample_run_app.dart
// Purpose: Simple "Environment Ready ✅" UI

import 'package:flutter/material.dart';

void main() {
  runApp(const EnvironmentReadyApp());
}

class EnvironmentReadyApp extends StatelessWidget {
  const EnvironmentReadyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Environment Check',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const EnvironmentReadyScreen(),
    );
  }
}

class EnvironmentReadyScreen extends StatelessWidget {
  const EnvironmentReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Environment'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 100,
            ),
            const SizedBox(height: 20),
            const Text(
              'Environment Ready ✅',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Flutter SDK is installed and configured',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                print('✅ Flutter environment verified successfully!');
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Start Building'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
