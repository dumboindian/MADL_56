// Week 3 - UI Widgets and Layout
// File 2: interactive_widgets.dart
// Purpose: TextField, ElevatedButton, IconButton with setState()

import 'package:flutter/material.dart';

void main() {
  runApp(const InteractiveWidgetsApp());
}

class InteractiveWidgetsApp extends StatelessWidget {
  const InteractiveWidgetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Interactive Widgets',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const InteractiveWidgetsScreen(),
    );
  }
}

class InteractiveWidgetsScreen extends StatefulWidget {
  const InteractiveWidgetsScreen({super.key});

  @override
  State<InteractiveWidgetsScreen> createState() =>
      _InteractiveWidgetsScreenState();
}

class _InteractiveWidgetsScreenState extends State<InteractiveWidgetsScreen> {
  final TextEditingController _textController = TextEditingController();
  String displayedText = 'Your text will appear here';
  int likeCount = 0;
  bool isFavorite = false;

  void updateDisplayText() {
    setState(() {
      displayedText = _textController.text.isEmpty
          ? 'Please enter some text'
          : _textController.text;
    });
  }

  void incrementLikes() {
    setState(() {
      likeCount++;
    });
  }

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Widgets'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TextField Section
            const Text(
              'TextField Demo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _textController,
              decoration: InputDecoration(
                labelText: 'Enter text',
                hintText: 'Type something...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.edit),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: updateDisplayText,
              child: const Text('Update Text'),
            ),
            const SizedBox(height: 20),

            // Display Text
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                displayedText,
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),

            // IconButton Section
            const Text(
              'IconButton Demo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Like Button
                Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.thumb_up),
                      iconSize: 40,
                      color: Colors.blue,
                      onPressed: incrementLikes,
                    ),
                    Text('Likes: $likeCount'),
                  ],
                ),
                // Favorite Button
                Column(
                  children: [
                    IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                      ),
                      iconSize: 40,
                      color: isFavorite ? Colors.red : Colors.grey,
                      onPressed: toggleFavorite,
                    ),
                    Text(isFavorite ? 'Favorited' : 'Not Favorited'),
                  ],
                ),
                // Share Button
                Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.share),
                      iconSize: 40,
                      color: Colors.green,
                      onPressed: () {
                        print('📤 Share button pressed!');
                      },
                    ),
                    const Text('Share'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
