// Week 1 - Environment Setup
// File 1: env_check.dart
// Purpose: Simulate Flutter SDK verification

void main() {
  print('=== Flutter Environment Check ===\n');
  
  // Simulate SDK version check
  String flutterVersion = '3.16.0';
  String dartVersion = '3.2.0';
  String channel = 'stable';
  
  print('✅ Flutter SDK: $flutterVersion');
  print('✅ Dart SDK: $dartVersion');
  print('✅ Channel: $channel');
  print('✅ Platform: ${getPlatform()}');
  
  // Check components
  print('\n--- Installed Components ---');
  List<String> components = [
    'Flutter Framework',
    'Dart VM',
    'Flutter Engine',
    'Material Design',
    'Cupertino (iOS-style widgets)'
  ];
  
  for (var component in components) {
    print('  ✓ $component');
  }
  
  print('\n🎉 Environment is ready for Flutter development!');
  print('📱 You can now create and run Flutter apps.\n');
}

String getPlatform() {
  // Simulate platform detection
  return 'Windows 11'; // Change based on your OS
}
