# Flutter MADL Course - 10 Week Practical Guide

Complete Flutter practical course with **25 files** covering all essential topics from environment setup to deployment.

## 📚 Course Structure

### Week 1 - Flutter Environment Setup (3 files)
- `env_check.dart` - Simulate Flutter SDK verification
- `sample_run_app.dart` - Simple "Environment Ready ✅" UI
- `project_structure_demo.dart` - Explain project folders

### Week 2 - Hello World App (2 files)
- `hello_world.dart` - Basic centered "Hello World" app with button
- `app_info_card.dart` - Card widget showing app info

### Week 3 - UI Widgets and Layout (3 files)
- `basic_layout.dart` - Row, Column, and Container demos
- `interactive_widgets.dart` - TextField, Buttons with setState()
- `app_theme_demo.dart` - Custom ThemeData application

### Week 4 - Interactive Form (2 files)
- `form_fields.dart` - Form with TextFormFields and validators
- `form_submit_logic.dart` - Submit logic with SnackBar and loading

### Week 5 - Layout Design (2 files)
- `layout_screen.dart` - Three-section layout (Header/Body/Footer)
- `reusable_widgets.dart` - Custom reusable widgets

### Week 6 - Icons, Images, and Charts (3 files)
- `icons_showcase.dart` - Material icons with colors and tooltips
- `image_gallery.dart` - Local and network images
- `bar_chart_demo.dart` - Custom bar chart implementation

### Week 7 - Navigation and Gestures (3 files)
- `main.dart` - Route setup (/home and /second)
- `home_screen.dart` - GestureDetector navigation
- `second_screen.dart` - Navigator.pop() demo

### Week 8 - File Handling (2 files)
- `file_utils.dart` - Async file read/write functions
- `file_screen.dart` - UI with FutureBuilder

### Week 9 - Firebase Integration (3 files)
- `firebase_mock.dart` - Simulated Firebase operations
- `data_input_screen.dart` - Form to add data
- `data_display_screen.dart` - ListView.builder to display data

### Week 10 - Testing and Deployment (2 files)
- `testing_tools.dart` - Test simulation functions
- `deploy_build_simulator.dart` - Build and deployment simulation

## 🚀 How to Run

Each file is a standalone Flutter/Dart application. To run any file:

```bash
# For Flutter UI files (.dart with MaterialApp)
flutter run <filename>.dart

# For pure Dart files (console output)
dart run <filename>.dart
```

### Examples:

```bash
# Run Week 1 environment check
dart run week1_environment_setup/env_check.dart

# Run Week 2 Hello World app
flutter run week2_hello_world/hello_world.dart

# Run Week 7 navigation demo
flutter run week7_navigation_gestures/main.dart
```

## 📋 Prerequisites

- Flutter SDK 3.0+
- Dart 3.0+
- VS Code or Android Studio
- Android/iOS emulator or physical device

## 🎯 Learning Objectives

By completing this course, you will learn:

✅ Flutter environment setup and project structure  
✅ Basic widgets (Text, Button, Container, Row, Column)  
✅ State management with setState()  
✅ Form handling and validation  
✅ Custom layouts and reusable widgets  
✅ Icons, images, and charts  
✅ Navigation and gesture detection  
✅ File I/O operations  
✅ Firebase integration (simulated)  
✅ Testing and deployment strategies  

## 📦 Dependencies

Most examples use only Flutter's built-in packages. For advanced features:

```yaml
dependencies:
  flutter:
    sdk: flutter
  # Optional for charts
  fl_chart: ^0.66.0
  # Optional for file paths
  path_provider: ^2.1.0
  # Optional for real Firebase
  firebase_core: ^2.24.0
  cloud_firestore: ^4.13.0
```

## 🎓 Course Tips

1. **Start from Week 1** - Build foundational knowledge
2. **Run each file** - See the code in action
3. **Modify and experiment** - Change colors, text, layouts
4. **Read comments** - Each file has detailed explanations
5. **Build progressively** - Each week builds on previous concepts

## 🛠️ Useful Commands

```bash
# Create new Flutter project
flutter create my_app

# Run app
flutter run

# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
flutter format .

# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

## 📱 Platform Support

All examples work on:
- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🤝 Contributing

This is a learning resource. Feel free to:
- Add more examples
- Improve existing code
- Fix bugs
- Add documentation

## 📄 License

Educational use - Free to use and modify

## 🎉 Completion

After completing all 10 weeks, you'll have:
- Built 25 different Flutter applications
- Mastered core Flutter concepts
- Created reusable components
- Learned deployment strategies
- Gained hands-on experience

---

**Happy Learning! 🚀**

*Created for MADL Flutter Course*
