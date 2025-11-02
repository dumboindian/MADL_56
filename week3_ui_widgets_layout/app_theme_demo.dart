// Week 3 - UI Widgets and Layout
// File 3: app_theme_demo.dart
// Purpose: Apply ThemeData with custom colors/fonts

import 'package:flutter/material.dart';

void main() {
  runApp(const AppThemeDemo());
}

class AppThemeDemo extends StatelessWidget {
  const AppThemeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Theme Demo',
      debugShowCheckedModeBanner: false,
      // Custom Theme Configuration
      theme: ThemeData(
        // Primary color scheme
        primarySwatch: Colors.deepPurple,
        primaryColor: Colors.deepPurple,
        
        // Use Material 3 design
        useMaterial3: true,
        
        // Color scheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        
        // Text theme
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),
        
        // Button theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        
        // AppBar theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
          elevation: 4,
          centerTitle: true,
        ),
        
        // Card theme
        cardTheme: CardTheme(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
      home: const ThemeScreen(),
    );
  }
}

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Demo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Display Large Text (uses theme)
            Text(
              'Custom Theme Applied',
              style: Theme.of(context).textTheme.displayLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            
            // Body Text (uses theme)
            Text(
              'This app uses a custom theme with deep purple colors.',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            // Card with theme styling
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Icon(
                      Icons.palette,
                      size: 60,
                      color: Theme.of(context).primaryColor,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Theme Features',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '• Custom primary color\n'
                      '• Consistent text styles\n'
                      '• Themed buttons\n'
                      '• Styled cards\n'
                      '• Material 3 design',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Buttons (automatically styled by theme)
            ElevatedButton(
              onPressed: () {
                print('✅ Elevated button pressed (themed)');
              },
              child: const Text('Elevated Button'),
            ),
            const SizedBox(height: 10),
            
            OutlinedButton(
              onPressed: () {
                print('✅ Outlined button pressed');
              },
              child: const Text('Outlined Button'),
            ),
            const SizedBox(height: 10),
            
            TextButton(
              onPressed: () {
                print('✅ Text button pressed');
              },
              child: const Text('Text Button'),
            ),
            const SizedBox(height: 30),
            
            // Color Palette Display
            const Text(
              'Color Palette',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildColorSwatch(
                  context,
                  Theme.of(context).primaryColor,
                  'Primary',
                ),
                _buildColorSwatch(
                  context,
                  Theme.of(context).colorScheme.secondary,
                  'Secondary',
                ),
                _buildColorSwatch(
                  context,
                  Theme.of(context).colorScheme.tertiary,
                  'Tertiary',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorSwatch(BuildContext context, Color color, String label) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(height: 5),
        Text(label),
      ],
    );
  }
}
