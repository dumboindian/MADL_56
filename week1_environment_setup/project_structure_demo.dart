// Week 1 - Environment Setup
// File 3: project_structure_demo.dart
// Purpose: Explain Flutter project folder structure

void main() {
  print('=== Flutter Project Structure ===\n');
  
  printProjectStructure();
  explainFolders();
}

void printProjectStructure() {
  print('''
my_flutter_app/
│
├── android/              # Android-specific files
├── ios/                  # iOS-specific files
├── web/                  # Web-specific files
├── windows/              # Windows-specific files
├── linux/                # Linux-specific files
├── macos/                # macOS-specific files
│
├── lib/                  # 📱 Main Dart code (YOUR CODE GOES HERE)
│   ├── main.dart         # Entry point of the app
│   ├── screens/          # UI screens
│   ├── widgets/          # Reusable widgets
│   ├── models/           # Data models
│   └── utils/            # Helper functions
│
├── test/                 # Unit and widget tests
│
├── assets/               # Images, fonts, JSON files
│   ├── images/
│   ├── fonts/
│   └── data/
│
├── pubspec.yaml          # 📦 Dependencies & assets configuration
├── pubspec.lock          # Locked dependency versions
├── analysis_options.yaml # Linting rules
└── README.md             # Project documentation
  ''');
}

void explainFolders() {
  print('\n--- Key Folders Explained ---\n');
  
  Map<String, String> explanations = {
    'lib/': 'Contains all your Dart code. This is where you write your app logic and UI.',
    'main.dart': 'The entry point of your Flutter app. Contains main() function.',
    'pubspec.yaml': 'Manages dependencies (packages) and assets (images, fonts).',
    'android/ & ios/': 'Platform-specific native code. Usually auto-generated.',
    'assets/': 'Store images, fonts, JSON files. Must declare in pubspec.yaml.',
    'test/': 'Write unit tests and widget tests here.',
  };
  
  explanations.forEach((folder, description) {
    print('📁 $folder');
    print('   → $description\n');
  });
  
  print('💡 TIP: 90% of your work happens in the lib/ folder!\n');
}
