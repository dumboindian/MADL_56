// Week 9 - Firebase Integration (Simulated)
// File 1: firebase_mock.dart
// Purpose: Simulate Firebase.initializeApp() success

/// Mock Firebase class to simulate Firebase operations
class MockFirebase {
  static bool _initialized = false;

  /// Simulate Firebase initialization
  static Future<void> initializeApp() async {
    print('🔥 Initializing Firebase...');
    
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));
    
    _initialized = true;
    
    print('✅ Firebase initialized successfully!');
    print('📱 App Name: Flutter MADL App');
    print('🔑 Project ID: flutter-madl-demo');
    print('🌐 Database URL: https://flutter-madl-demo.firebaseio.com');
  }

  /// Check if Firebase is initialized
  static bool isInitialized() {
    return _initialized;
  }
}

/// Mock Firestore Database
class MockFirestore {
  static final List<Map<String, dynamic>> _database = [];

  /// Add document to collection
  static Future<String> addDocument(
    String collection,
    Map<String, dynamic> data,
  ) async {
    print('📝 Adding document to "$collection" collection...');
    
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Generate mock document ID
    String docId = 'doc_${DateTime.now().millisecondsSinceEpoch}';
    
    // Add to mock database
    _database.add({
      'id': docId,
      'collection': collection,
      'data': data,
      'timestamp': DateTime.now(),
    });
    
    print('✅ Document added with ID: $docId');
    return docId;
  }

  /// Get all documents from collection
  static Future<List<Map<String, dynamic>>> getDocuments(
    String collection,
  ) async {
    print('📖 Fetching documents from "$collection" collection...');
    
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Filter documents by collection
    List<Map<String, dynamic>> documents = _database
        .where((doc) => doc['collection'] == collection)
        .map((doc) => {
              'id': doc['id'],
              ...doc['data'] as Map<String, dynamic>,
            })
        .toList();
    
    print('✅ Retrieved ${documents.length} documents');
    return documents;
  }

  /// Update document
  static Future<void> updateDocument(
    String collection,
    String docId,
    Map<String, dynamic> data,
  ) async {
    print('✏️ Updating document $docId...');
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    int index = _database.indexWhere(
      (doc) => doc['id'] == docId && doc['collection'] == collection,
    );
    
    if (index != -1) {
      _database[index]['data'] = data;
      _database[index]['timestamp'] = DateTime.now();
      print('✅ Document updated successfully');
    } else {
      print('❌ Document not found');
    }
  }

  /// Delete document
  static Future<void> deleteDocument(String collection, String docId) async {
    print('🗑️ Deleting document $docId...');
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    _database.removeWhere(
      (doc) => doc['id'] == docId && doc['collection'] == collection,
    );
    
    print('✅ Document deleted successfully');
  }

  /// Clear all data (for testing)
  static void clearAll() {
    _database.clear();
    print('🧹 All data cleared');
  }
}

/// Mock Firebase Authentication
class MockAuth {
  static String? _currentUser;

  /// Sign in with email and password
  static Future<String?> signIn(String email, String password) async {
    print('🔐 Signing in user: $email');
    
    await Future.delayed(const Duration(seconds: 1));
    
    // Simulate successful login
    _currentUser = email;
    print('✅ User signed in successfully');
    return email;
  }

  /// Sign out
  static Future<void> signOut() async {
    print('👋 Signing out user...');
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    _currentUser = null;
    print('✅ User signed out');
  }

  /// Get current user
  static String? getCurrentUser() {
    return _currentUser;
  }

  /// Check if user is signed in
  static bool isSignedIn() {
    return _currentUser != null;
  }
}

// Example usage
void main() async {
  print('=== Firebase Mock Demo ===\n');

  // Initialize Firebase
  await MockFirebase.initializeApp();
  print('\n--- Firebase Initialized: ${MockFirebase.isInitialized()} ---\n');

  // Authentication
  print('--- Authentication ---');
  await MockAuth.signIn('user@example.com', 'password123');
  print('Current User: ${MockAuth.getCurrentUser()}');
  print('Is Signed In: ${MockAuth.isSignedIn()}\n');

  // Firestore Operations
  print('--- Firestore Operations ---');
  
  // Add documents
  await MockFirestore.addDocument('users', {
    'name': 'John Doe',
    'email': 'john@example.com',
    'age': 25,
  });
  
  await MockFirestore.addDocument('users', {
    'name': 'Jane Smith',
    'email': 'jane@example.com',
    'age': 28,
  });
  
  // Get documents
  print('');
  List<Map<String, dynamic>> users = await MockFirestore.getDocuments('users');
  print('\nUsers in database:');
  for (var user in users) {
    print('  - ${user['name']} (${user['email']})');
  }

  // Sign out
  print('');
  await MockAuth.signOut();
  
  print('\n=== Demo Complete ===');
}
