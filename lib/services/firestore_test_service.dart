import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreTestService {
  static const String _testCollection = 'testConnection';
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Test Firestore connection
  Future<bool> testConnection() async {
    try {
      // Try to write a test document
      await _firestore
          .collection(_testCollection)
          .doc('test')
          .set({
        'message': 'Hello Firestore!',
        'timestamp': FieldValue.serverTimestamp(),
        'userId': _auth.currentUser?.uid ?? 'anonymous',
      });

      // Try to read the document back
      final doc = await _firestore
          .collection(_testCollection)
          .doc('test')
          .get();

      if (doc.exists) {
        print('✅ Firestore connection successful!');
        print('Document data: ${doc.data()}');
        
        // Clean up test document
        await _firestore
            .collection(_testCollection)
            .doc('test')
            .delete();
        
        return true;
      }
      return false;
    } catch (e) {
      print('❌ Firestore connection failed: $e');
      return false;
    }
  }

  // Test user profile creation
  Future<bool> testUserProfileCreation() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        print('❌ No authenticated user found');
        return false;
      }

      // Create a test profile
      await _firestore
          .collection('userProfiles')
          .doc(user.uid)
          .set({
        'uid': user.uid,
        'displayName': 'Test User',
        'email': user.email ?? 'test@example.com',
        'phone': '+94 71 234 5678',
        'bio': 'This is a test profile',
        'role': 'Ayurvedic Student',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      print('✅ Test user profile created successfully!');
      return true;
    } catch (e) {
      print('❌ Test user profile creation failed: $e');
      return false;
    }
  }

  // Clean up test data
  Future<void> cleanupTestData() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        await _firestore
            .collection('userProfiles')
            .doc(user.uid)
            .delete();
        print('✅ Test data cleaned up');
      }
    } catch (e) {
      print('❌ Error cleaning up test data: $e');
    }
  }
}
