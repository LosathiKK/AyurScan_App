import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SimpleFirestoreTest {
  static Future<void> testBasicConnection() async {
    try {
      print('🔍 Testing basic Firestore connection...');
      
      // Test 1: Check if Firestore instance is available
      final firestore = FirebaseFirestore.instance;
      print('✅ Firestore instance created');
      
      // Test 2: Check if user is authenticated
      final user = FirebaseAuth.instance.currentUser;
      print('👤 Current user: ${user?.uid ?? "No user"}');
      
      // Test 3: Try to write a simple document
      print('📝 Attempting to write test document...');
      await firestore.collection('_test').doc('_test').set({
        'test': true,
        'timestamp': FieldValue.serverTimestamp(),
        'user_id': user?.uid ?? 'anonymous',
      });
      print('✅ Test document written successfully');
      
      // Test 4: Try to read the document back
      print('📖 Attempting to read test document...');
      final doc = await firestore.collection('_test').doc('_test').get();
      print('✅ Test document read successfully: ${doc.data()}');
      
      // Test 5: Clean up
      print('🧹 Cleaning up test document...');
      await firestore.collection('_test').doc('_test').delete();
      print('✅ Test document deleted successfully');
      
      print('🎉 All tests passed! Firestore is working correctly.');
      
    } catch (e) {
      print('❌ Firestore test failed: $e');
      print('Error type: ${e.runtimeType}');
      if (e.toString().contains('channel')) {
        print('💡 This appears to be a channel connection issue.');
        print('💡 Possible solutions:');
        print('   1. Check internet connection');
        print('   2. Verify Firebase project is active');
        print('   3. Check Firestore security rules');
        print('   4. Try restarting the app');
      }
    }
  }
}
