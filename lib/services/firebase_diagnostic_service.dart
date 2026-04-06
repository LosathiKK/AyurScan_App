import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseDiagnosticService {
  static Future<Map<String, dynamic>> runDiagnostics() async {
    final results = <String, dynamic>{};
    
    try {
      // 1. Check Firebase Core
      results['firebase_core'] = {
        'status': 'success',
        'message': 'Firebase Core initialized successfully',
        'app_name': Firebase.app().name,
        'options': Firebase.app().options.projectId,
      };
    } catch (e) {
      results['firebase_core'] = {
        'status': 'error',
        'message': 'Firebase Core error: $e',
      };
    }

    try {
      // 2. Check Firebase Auth
      final auth = FirebaseAuth.instance;
      final user = auth.currentUser;
      results['firebase_auth'] = {
        'status': 'success',
        'message': 'Firebase Auth initialized successfully',
        'current_user': user?.uid ?? 'No user signed in',
        'user_email': user?.email ?? 'No email',
        'user_display_name': user?.displayName ?? 'No display name',
      };
    } catch (e) {
      results['firebase_auth'] = {
        'status': 'error',
        'message': 'Firebase Auth error: $e',
      };
    }

    try {
      // 3. Check Firestore
      final firestore = FirebaseFirestore.instance;
      results['firestore'] = {
        'status': 'success',
        'message': 'Firestore initialized successfully',
        'settings': {
          'cache_size_bytes': firestore.settings.cacheSizeBytes,
          'host': firestore.settings.host,
        },
      };
    } catch (e) {
      results['firestore'] = {
        'status': 'error',
        'message': 'Firestore error: $e',
      };
    }

    try {
      // 4. Test Firestore Connection
      final firestore = FirebaseFirestore.instance;
      await firestore.collection('_test').doc('_test').set({
        'test': true,
        'timestamp': FieldValue.serverTimestamp(),
      });
      
      final doc = await firestore.collection('_test').doc('_test').get();
      await firestore.collection('_test').doc('_test').delete();
      
      results['firestore_connection'] = {
        'status': 'success',
        'message': 'Firestore connection test successful',
        'document_exists': doc.exists,
        'document_data': doc.data(),
      };
    } catch (e) {
      results['firestore_connection'] = {
        'status': 'error',
        'message': 'Firestore connection test failed: $e',
      };
    }

    try {
      // 5. Check Firestore Rules
      final firestore = FirebaseFirestore.instance;
      final user = FirebaseAuth.instance.currentUser;
      
      if (user != null) {
        // Try to read a document that should be allowed
        await firestore.collection('userProfiles').doc(user.uid).get();
        results['firestore_rules'] = {
          'status': 'success',
          'message': 'Firestore rules test successful',
        };
      } else {
        results['firestore_rules'] = {
          'status': 'warning',
          'message': 'Cannot test rules - no user signed in',
        };
      }
    } catch (e) {
      results['firestore_rules'] = {
        'status': 'error',
        'message': 'Firestore rules test failed: $e',
      };
    }

    return results;
  }

  static void printDiagnostics(Map<String, dynamic> results) {
    print('🔍 Firebase Diagnostics Results:');
    print('================================');
    
    results.forEach((key, value) {
      final status = value['status'];
      final message = value['message'];
      
      String emoji;
      switch (status) {
        case 'success':
          emoji = '✅';
          break;
        case 'warning':
          emoji = '⚠️';
          break;
        case 'error':
          emoji = '❌';
          break;
        default:
          emoji = '❓';
      }
      
      print('$emoji $key: $message');
      
      if (value is Map<String, dynamic>) {
        value.forEach((subKey, subValue) {
          if (subKey != 'status' && subKey != 'message') {
            print('   $subKey: $subValue');
          }
        });
      }
      print('');
    });
  }
}
