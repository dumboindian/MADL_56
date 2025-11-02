// Week 2 - Hello World App
// File 2: app_info_card.dart
// Purpose: Card widget showing app name/version/developer

import 'package:flutter/material.dart';

void main() {
  runApp(const AppInfoApp());
}

class AppInfoApp extends StatelessWidget {
  const AppInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Info Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const AppInfoScreen(),
    );
  }
}

class AppInfoScreen extends StatelessWidget {
  const AppInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Information'),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.flutter_dash,
                    size: 80,
                    color: Colors.purple,
                  ),
                  const SizedBox(height: 20),
                  const ListTile(
                    leading: Icon(Icons.app_settings_alt, color: Colors.purple),
                    title: Text(
                      'App Name',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('Flutter Learning App'),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: Icon(Icons.info_outline, color: Colors.purple),
                    title: Text(
                      'Version',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('1.0.0'),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: Icon(Icons.person, color: Colors.purple),
                    title: Text(
                      'Developer',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('MADL Student'),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: Icon(Icons.calendar_today, color: Colors.purple),
                    title: Text(
                      'Release Date',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('November 2024'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      print('📱 App Info: Flutter Learning App v1.0.0');
                    },
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Acknowledge'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
