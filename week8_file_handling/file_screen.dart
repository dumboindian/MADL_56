// Week 8 - File Handling
// File 2: file_screen.dart
// Purpose: Flutter UI using FutureBuilder to show file content

import 'package:flutter/material.dart';
import 'dart:io';

void main() {
  runApp(const FileHandlingApp());
}

class FileHandlingApp extends StatelessWidget {
  const FileHandlingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'File Handling',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        useMaterial3: true,
      ),
      home: const FileScreen(),
    );
  }
}

class FileScreen extends StatefulWidget {
  const FileScreen({super.key});

  @override
  State<FileScreen> createState() => _FileScreenState();
}

class _FileScreenState extends State<FileScreen> {
  final TextEditingController _textController = TextEditingController();
  String filePath = 'flutter_notes.txt';
  
  // Key to refresh FutureBuilder
  int _refreshKey = 0;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  /// Write text to file
  Future<void> writeToFile() async {
    if (_textController.text.isEmpty) {
      _showSnackBar('Please enter some text', Colors.orange);
      return;
    }

    try {
      final file = File(filePath);
      await file.writeAsString(_textController.text);
      _showSnackBar('✅ File saved successfully!', Colors.green);
      _textController.clear();
      
      // Refresh the UI
      setState(() {
        _refreshKey++;
      });
    } catch (e) {
      _showSnackBar('❌ Error: $e', Colors.red);
    }
  }

  /// Append text to file
  Future<void> appendToFile() async {
    if (_textController.text.isEmpty) {
      _showSnackBar('Please enter some text', Colors.orange);
      return;
    }

    try {
      final file = File(filePath);
      
      if (await file.exists()) {
        String existing = await file.readAsString();
        await file.writeAsString('$existing\n${_textController.text}');
      } else {
        await file.writeAsString(_textController.text);
      }
      
      _showSnackBar('✅ Text appended successfully!', Colors.green);
      _textController.clear();
      
      setState(() {
        _refreshKey++;
      });
    } catch (e) {
      _showSnackBar('❌ Error: $e', Colors.red);
    }
  }

  /// Read file content
  Future<String> readFile() async {
    try {
      final file = File(filePath);
      
      if (await file.exists()) {
        return await file.readAsString();
      } else {
        return 'No file found. Write something to create a file.';
      }
    } catch (e) {
      return 'Error reading file: $e';
    }
  }

  /// Delete file
  Future<void> deleteFile() async {
    try {
      final file = File(filePath);
      
      if (await file.exists()) {
        await file.delete();
        _showSnackBar('🗑️ File deleted successfully!', Colors.blue);
        
        setState(() {
          _refreshKey++;
        });
      } else {
        _showSnackBar('No file to delete', Colors.orange);
      }
    } catch (e) {
      _showSnackBar('❌ Error: $e', Colors.red);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('File Handling Demo'),
        centerTitle: true,
        backgroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            const Icon(
              Icons.insert_drive_file,
              size: 60,
              color: Colors.brown,
            ),
            const SizedBox(height: 10),
            const Text(
              'File Operations',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 5),
            Text(
              'File: $filePath',
              style: const TextStyle(
                color: Colors.grey,
                fontFamily: 'monospace',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Input Section
            const Text(
              'Write to File',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _textController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Enter text to save...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.edit),
              ),
            ),
            const SizedBox(height: 15),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: writeToFile,
                    icon: const Icon(Icons.save),
                    label: const Text('Save'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: appendToFile,
                    icon: const Icon(Icons.add),
                    label: const Text('Append'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: deleteFile,
              icon: const Icon(Icons.delete),
              label: const Text('Delete File'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
              ),
            ),
            const SizedBox(height: 30),

            // File Content Display with FutureBuilder
            const Text(
              'File Content',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            
            // FutureBuilder to display file content
            FutureBuilder<String>(
              key: ValueKey(_refreshKey), // Force rebuild when key changes
              future: readFile(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Card(
                    color: Colors.red.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          const Icon(Icons.error, color: Colors.red, size: 40),
                          const SizedBox(height: 10),
                          Text(
                            'Error: ${snapshot.error}',
                            style: const TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (snapshot.hasData) {
                  return Card(
                    elevation: 3,
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      constraints: const BoxConstraints(minHeight: 150),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.description, color: Colors.brown),
                              const SizedBox(width: 10),
                              const Text(
                                'Stored Content:',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(Icons.refresh),
                                onPressed: () {
                                  setState(() {
                                    _refreshKey++;
                                  });
                                },
                                tooltip: 'Refresh',
                              ),
                            ],
                          ),
                          const Divider(),
                          Text(
                            snapshot.data!,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  return const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text('No data available'),
                    ),
                  );
                }
              },
            ),
            const SizedBox(height: 30),

            // Info Section
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue),
                      SizedBox(width: 10),
                      Text(
                        'File Handling Tips:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text('• Use dart:io for file operations'),
                  Text('• Always use try-catch for error handling'),
                  Text('• Use FutureBuilder for async file reads'),
                  Text('• Use path_provider package for proper paths'),
                  Text('• Files are stored in app directory'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
