// Week 6 - Icons, Images, and Charts
// File 1: icons_showcase.dart
// Purpose: Display Material icons with colors and tooltips

import 'package:flutter/material.dart';

void main() {
  runApp(const IconsShowcaseApp());
}

class IconsShowcaseApp extends StatelessWidget {
  const IconsShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Icons Showcase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const IconsShowcaseScreen(),
    );
  }
}

class IconsShowcaseScreen extends StatelessWidget {
  const IconsShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Material Icons Showcase'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Icon Categories',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // Communication Icons
            _buildIconSection(
              'Communication',
              [
                _IconData(Icons.phone, 'Phone', Colors.green),
                _IconData(Icons.email, 'Email', Colors.blue),
                _IconData(Icons.message, 'Message', Colors.orange),
                _IconData(Icons.chat, 'Chat', Colors.purple),
                _IconData(Icons.videocam, 'Video', Colors.red),
              ],
            ),
            const SizedBox(height: 20),

            // Social Icons
            _buildIconSection(
              'Social',
              [
                _IconData(Icons.favorite, 'Favorite', Colors.red),
                _IconData(Icons.thumb_up, 'Like', Colors.blue),
                _IconData(Icons.share, 'Share', Colors.green),
                _IconData(Icons.comment, 'Comment', Colors.orange),
                _IconData(Icons.bookmark, 'Bookmark', Colors.amber),
              ],
            ),
            const SizedBox(height: 20),

            // Navigation Icons
            _buildIconSection(
              'Navigation',
              [
                _IconData(Icons.home, 'Home', Colors.indigo),
                _IconData(Icons.search, 'Search', Colors.teal),
                _IconData(Icons.menu, 'Menu', Colors.grey),
                _IconData(Icons.arrow_back, 'Back', Colors.black),
                _IconData(Icons.settings, 'Settings', Colors.blueGrey),
              ],
            ),
            const SizedBox(height: 20),

            // Media Icons
            _buildIconSection(
              'Media',
              [
                _IconData(Icons.play_arrow, 'Play', Colors.green),
                _IconData(Icons.pause, 'Pause', Colors.orange),
                _IconData(Icons.stop, 'Stop', Colors.red),
                _IconData(Icons.skip_next, 'Next', Colors.blue),
                _IconData(Icons.volume_up, 'Volume', Colors.purple),
              ],
            ),
            const SizedBox(height: 20),

            // File Icons
            _buildIconSection(
              'Files',
              [
                _IconData(Icons.folder, 'Folder', Colors.amber),
                _IconData(Icons.insert_drive_file, 'File', Colors.grey),
                _IconData(Icons.cloud_upload, 'Upload', Colors.blue),
                _IconData(Icons.cloud_download, 'Download', Colors.green),
                _IconData(Icons.delete, 'Delete', Colors.red),
              ],
            ),
            const SizedBox(height: 20),

            // Using Wrap widget for flexible icon layout
            const Text(
              'All Icons (Wrap Widget)',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Wrap(
                spacing: 15,
                runSpacing: 15,
                children: [
                  _buildIconWithTooltip(Icons.star, 'Star', Colors.amber),
                  _buildIconWithTooltip(Icons.person, 'Person', Colors.blue),
                  _buildIconWithTooltip(Icons.location_on, 'Location', Colors.red),
                  _buildIconWithTooltip(Icons.camera, 'Camera', Colors.purple),
                  _buildIconWithTooltip(Icons.mic, 'Microphone', Colors.green),
                  _buildIconWithTooltip(Icons.notifications, 'Notifications', Colors.orange),
                  _buildIconWithTooltip(Icons.lock, 'Lock', Colors.grey),
                  _buildIconWithTooltip(Icons.shopping_cart, 'Cart', Colors.teal),
                  _buildIconWithTooltip(Icons.calendar_today, 'Calendar', Colors.indigo),
                  _buildIconWithTooltip(Icons.access_time, 'Time', Colors.cyan),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconSection(String title, List<_IconData> icons) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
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
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: icons
                  .map((iconData) => _buildIconWithTooltip(
                        iconData.icon,
                        iconData.label,
                        iconData.color,
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconWithTooltip(IconData icon, String label, Color color) {
    return Tooltip(
      message: label,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: color,
              size: 30,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _IconData {
  final IconData icon;
  final String label;
  final Color color;

  _IconData(this.icon, this.label, this.color);
}
