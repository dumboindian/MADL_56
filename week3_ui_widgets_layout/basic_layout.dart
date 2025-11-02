// Week 3 - UI Widgets and Layout
// File 1: basic_layout.dart
// Purpose: Use Row, Column, and Container with colorful boxes

import 'package:flutter/material.dart';

void main() {
  runApp(const BasicLayoutApp());
}

class BasicLayoutApp extends StatelessWidget {
  const BasicLayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Basic Layout',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const BasicLayoutScreen(),
    );
  }
}

class BasicLayoutScreen extends StatelessWidget {
  const BasicLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basic Layout Demo'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Section 1: Row Layout
            const Text(
              'Row Layout (Horizontal)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildColorBox(Colors.red, 'Box 1'),
                _buildColorBox(Colors.green, 'Box 2'),
                _buildColorBox(Colors.blue, 'Box 3'),
              ],
            ),
            const SizedBox(height: 30),

            // Section 2: Column Layout
            const Text(
              'Column Layout (Vertical)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Column(
              children: [
                _buildColorBox(Colors.orange, 'Box A', width: double.infinity),
                const SizedBox(height: 10),
                _buildColorBox(Colors.purple, 'Box B', width: double.infinity),
                const SizedBox(height: 10),
                _buildColorBox(Colors.pink, 'Box C', width: double.infinity),
              ],
            ),
            const SizedBox(height: 30),

            // Section 3: Container with Padding and Margin
            const Text(
              'Container with Padding & Margin',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Text(
                'This is a Container with:\n'
                '• Margin: 10px\n'
                '• Padding: 20px\n'
                '• Border Radius: 15px\n'
                '• Box Shadow',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorBox(Color color, String label, {double width = 80}) {
    return Container(
      width: width,
      height: 80,
      margin: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
