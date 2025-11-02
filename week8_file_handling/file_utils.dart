// Week 8 - File Handling
// File 1: file_utils.dart
// Purpose: Async functions to write/read text file using dart:io

import 'dart:io';

/// Utility class for file operations
class FileUtils {
  /// Get the file path for storing data
  /// In a real app, use path_provider package to get proper directory
  static String getFilePath() {
    // For demonstration, using current directory
    // In production, use: getApplicationDocumentsDirectory() from path_provider
    return 'user_data.txt';
  }

  /// Write text content to a file
  /// Returns true if successful, false otherwise
  static Future<bool> writeToFile(String content) async {
    try {
      final file = File(getFilePath());
      await file.writeAsString(content);
      print('✅ File written successfully: ${file.path}');
      return true;
    } catch (e) {
      print('❌ Error writing file: $e');
      return false;
    }
  }

  /// Append text content to existing file
  static Future<bool> appendToFile(String content) async {
    try {
      final file = File(getFilePath());
      
      // Check if file exists
      if (await file.exists()) {
        // Read existing content
        String existingContent = await file.readAsString();
        // Append new content
        await file.writeAsString('$existingContent\n$content');
      } else {
        // Create new file with content
        await file.writeAsString(content);
      }
      
      print('✅ Content appended successfully');
      return true;
    } catch (e) {
      print('❌ Error appending to file: $e');
      return false;
    }
  }

  /// Read text content from a file
  /// Returns file content as String, or null if error occurs
  static Future<String?> readFromFile() async {
    try {
      final file = File(getFilePath());
      
      // Check if file exists
      if (!await file.exists()) {
        print('⚠️ File does not exist');
        return null;
      }
      
      // Read file content
      String content = await file.readAsString();
      print('✅ File read successfully');
      return content;
    } catch (e) {
      print('❌ Error reading file: $e');
      return null;
    }
  }

  /// Delete the file
  static Future<bool> deleteFile() async {
    try {
      final file = File(getFilePath());
      
      if (await file.exists()) {
        await file.delete();
        print('✅ File deleted successfully');
        return true;
      } else {
        print('⚠️ File does not exist');
        return false;
      }
    } catch (e) {
      print('❌ Error deleting file: $e');
      return false;
    }
  }

  /// Check if file exists
  static Future<bool> fileExists() async {
    try {
      final file = File(getFilePath());
      return await file.exists();
    } catch (e) {
      print('❌ Error checking file existence: $e');
      return false;
    }
  }

  /// Get file size in bytes
  static Future<int?> getFileSize() async {
    try {
      final file = File(getFilePath());
      
      if (await file.exists()) {
        int size = await file.length();
        print('📊 File size: $size bytes');
        return size;
      } else {
        print('⚠️ File does not exist');
        return null;
      }
    } catch (e) {
      print('❌ Error getting file size: $e');
      return null;
    }
  }

  /// Read file line by line
  static Future<List<String>?> readFileLines() async {
    try {
      final file = File(getFilePath());
      
      if (!await file.exists()) {
        print('⚠️ File does not exist');
        return null;
      }
      
      List<String> lines = await file.readAsLines();
      print('✅ Read ${lines.length} lines from file');
      return lines;
    } catch (e) {
      print('❌ Error reading file lines: $e');
      return null;
    }
  }

  /// Write list of lines to file
  static Future<bool> writeLines(List<String> lines) async {
    try {
      final file = File(getFilePath());
      await file.writeAsString(lines.join('\n'));
      print('✅ ${lines.length} lines written to file');
      return true;
    } catch (e) {
      print('❌ Error writing lines: $e');
      return false;
    }
  }
}

// Example usage (for testing)
void main() async {
  print('=== File Handling Demo ===\n');

  // Write to file
  print('1. Writing to file...');
  await FileUtils.writeToFile('Hello, Flutter!');
  
  // Read from file
  print('\n2. Reading from file...');
  String? content = await FileUtils.readFromFile();
  if (content != null) {
    print('Content: $content');
  }
  
  // Append to file
  print('\n3. Appending to file...');
  await FileUtils.appendToFile('This is a new line.');
  
  // Read updated content
  print('\n4. Reading updated content...');
  content = await FileUtils.readFromFile();
  if (content != null) {
    print('Updated Content:\n$content');
  }
  
  // Check file size
  print('\n5. Checking file size...');
  await FileUtils.getFileSize();
  
  // Read lines
  print('\n6. Reading file lines...');
  List<String>? lines = await FileUtils.readFileLines();
  if (lines != null) {
    for (int i = 0; i < lines.length; i++) {
      print('Line ${i + 1}: ${lines[i]}');
    }
  }
  
  // Check if file exists
  print('\n7. Checking if file exists...');
  bool exists = await FileUtils.fileExists();
  print('File exists: $exists');
  
  // Delete file
  print('\n8. Deleting file...');
  await FileUtils.deleteFile();
  
  print('\n=== Demo Complete ===');
}
