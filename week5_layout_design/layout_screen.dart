// Week 5 - Layout Design
// File 1: layout_screen.dart
// Purpose: Three-section layout (Header / Body / Footer) using Expanded, Flexible, SizedBox

import 'package:flutter/material.dart';

void main() {
  runApp(const LayoutDesignApp());
}

class LayoutDesignApp extends StatelessWidget {
  const LayoutDesignApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Layout Design',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const LayoutScreen(),
    );
  }
}

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // HEADER SECTION (Fixed height)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade700, Colors.orange.shade400],
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'My App',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings, color: Colors.white),
                        onPressed: () {
                          print('Settings pressed');
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Welcome to the Layout Demo',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // BODY SECTION (Flexible/Expanded - takes remaining space)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Body Section',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'This section uses Expanded widget to take all available space between header and footer.',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),

                  // Row with Flexible widgets
                  Row(
                    children: [
                      Flexible(
                        flex: 2,
                        child: _buildCard(
                          'Flex: 2',
                          Colors.blue,
                          'Takes 2/3 of space',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        flex: 1,
                        child: _buildCard(
                          'Flex: 1',
                          Colors.green,
                          'Takes 1/3 of space',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Full width cards
                  _buildCard(
                    'Full Width Card',
                    Colors.purple,
                    'This card spans the entire width',
                  ),
                  const SizedBox(height: 10),
                  _buildCard(
                    'Another Card',
                    Colors.teal,
                    'Demonstrating scrollable content',
                  ),
                  const SizedBox(height: 10),
                  _buildCard(
                    'More Content',
                    Colors.pink,
                    'Add more cards to see scrolling',
                  ),

                  // SizedBox for spacing
                  const SizedBox(height: 30),

                  // Info section
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '💡 Layout Tips:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text('• Expanded: Takes all available space'),
                        Text('• Flexible: Takes proportional space (flex ratio)'),
                        Text('• SizedBox: Fixed spacing between widgets'),
                        Text('• Column: Vertical layout'),
                        Text('• Row: Horizontal layout'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // FOOTER SECTION (Fixed height)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 5,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildFooterButton(Icons.home, 'Home'),
                _buildFooterButton(Icons.search, 'Search'),
                _buildFooterButton(Icons.favorite, 'Favorites'),
                _buildFooterButton(Icons.person, 'Profile'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String title, Color color, String subtitle) {
    return Card(
      color: color.withOpacity(0.1),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterButton(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.orange),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
