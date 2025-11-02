// Week 5 - Layout Design
// File 2: reusable_widgets.dart
// Purpose: Define custom reusable widgets (HeaderSection, IconRow)

import 'package:flutter/material.dart';

void main() {
  runApp(const ReusableWidgetsApp());
}

class ReusableWidgetsApp extends StatelessWidget {
  const ReusableWidgetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reusable Widgets',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.cyan,
        useMaterial3: true,
      ),
      home: const ReusableWidgetsScreen(),
    );
  }
}

class ReusableWidgetsScreen extends StatelessWidget {
  const ReusableWidgetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Using custom HeaderSection widget
          const HeaderSection(
            title: 'Reusable Widgets',
            subtitle: 'Build once, use everywhere',
            backgroundColor: Colors.cyan,
          ),

          // Body content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Using custom InfoCard widget
                  const InfoCard(
                    icon: Icons.widgets,
                    title: 'What are Reusable Widgets?',
                    description:
                        'Reusable widgets are custom widgets that you create once and use multiple times throughout your app.',
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 15),

                  const InfoCard(
                    icon: Icons.speed,
                    title: 'Benefits',
                    description:
                        'Saves time, reduces code duplication, easier maintenance, and consistent UI.',
                    color: Colors.green,
                  ),
                  const SizedBox(height: 15),

                  const InfoCard(
                    icon: Icons.code,
                    title: 'How to Create',
                    description:
                        'Create a class that extends StatelessWidget or StatefulWidget with customizable parameters.',
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 30),

                  // Using custom IconRow widget
                  const Text(
                    'Icon Row Examples',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),

                  IconRow(
                    icons: const [
                      Icons.home,
                      Icons.search,
                      Icons.favorite,
                      Icons.settings,
                    ],
                    color: Colors.cyan,
                    onIconTap: (index) {
                      print('Icon $index tapped');
                    },
                  ),
                  const SizedBox(height: 15),

                  IconRow(
                    icons: const [
                      Icons.phone,
                      Icons.email,
                      Icons.message,
                      Icons.videocam,
                    ],
                    color: Colors.purple,
                    onIconTap: (index) {
                      print('Communication icon $index tapped');
                    },
                  ),
                  const SizedBox(height: 30),

                  // Using custom ActionButton widget
                  const Text(
                    'Action Buttons',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),

                  ActionButton(
                    label: 'Primary Action',
                    icon: Icons.check_circle,
                    color: Colors.cyan,
                    onPressed: () {
                      print('Primary action pressed');
                    },
                  ),
                  const SizedBox(height: 10),

                  ActionButton(
                    label: 'Secondary Action',
                    icon: Icons.star,
                    color: Colors.amber,
                    onPressed: () {
                      print('Secondary action pressed');
                    },
                  ),
                  const SizedBox(height: 10),

                  ActionButton(
                    label: 'Delete Action',
                    icon: Icons.delete,
                    color: Colors.red,
                    onPressed: () {
                      print('Delete action pressed');
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ========================================
// CUSTOM REUSABLE WIDGETS
// ========================================

/// Custom Header Section Widget
class HeaderSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color backgroundColor;

  const HeaderSection({
    super.key,
    required this.title,
    required this.subtitle,
    this.backgroundColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            backgroundColor,
            backgroundColor.withOpacity(0.7),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom Info Card Widget
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    description,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Custom Icon Row Widget
class IconRow extends StatelessWidget {
  final List<IconData> icons;
  final Color color;
  final Function(int) onIconTap;

  const IconRow({
    super.key,
    required this.icons,
    required this.onIconTap,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          icons.length,
          (index) => IconButton(
            icon: Icon(icons[index]),
            color: color,
            iconSize: 30,
            onPressed: () => onIconTap(index),
          ),
        ),
      ),
    );
  }
}

/// Custom Action Button Widget
class ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
