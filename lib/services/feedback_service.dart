import 'package:http/http.dart' as http;
import 'dart:convert';

class FeedbackService {
  // Backend API URL - Use localhost for Android emulator
  // For Android emulator: 10.0.2.2 maps to host machine's localhost
  static const String baseUrl = 'http://10.0.2.2:8000/api/mobile';
  
  /// Submit feedback to the backend
  static Future<Map<String, dynamic>> submitFeedback({
    required String userName,
    required String subject,
    required String message,
    required String feedbackType,
    required String priority,
    required String userEmail,
    String? userPhone,
  }) async {
    try {
      print('🔄 Submitting feedback to backend...');
      print('📡 Target URL: $baseUrl/feedback');
      
      // Prepare the feedback data
      final feedbackData = {
        'user_name': userName,
        'user_email': userEmail,
        'user_phone': userPhone,
        'subject': subject,
        'message': message,
        'feedback_type': feedbackType,
        'priority': priority,
      };
      
      // Remove null values (except userPhone which can be null)
      feedbackData.removeWhere((key, value) => value == null && key != 'user_phone');
      
      print('📤 Sending data: ${jsonEncode(feedbackData)}');
      
      final response = await http.post(
        Uri.parse('$baseUrl/feedback'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(feedbackData),
      );

      print('📡 Feedback API Response Status: ${response.statusCode}');
      print('📡 Response Body: ${response.body}');
      print('📡 Response Headers: ${response.headers}');
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        print('✅ Feedback submitted successfully');
        print('✅ Response: $responseData');
        return responseData;
      } else {
        print('❌ Feedback API Error: ${response.statusCode}');
        print('❌ Error Body: ${response.body}');
        print('❌ Error Headers: ${response.headers}');
        throw Exception('Failed to submit feedback: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('❌ Feedback submission error: $e');
      print('❌ Error type: ${e.runtimeType}');
      if (e is http.ClientException) {
        print('❌ Network connection failed - Check if backend is running');
        throw Exception('Cannot connect to backend server. Please check your internet connection and ensure the backend is running.');
      } else {
        throw Exception('Network error: $e');
      }
    }
  }

  /// Get verified feedback (for future use if you want to show public feedback)
  static Future<List<Map<String, dynamic>>> getVerifiedFeedback({
    int skip = 0,
    int limit = 20,
    String? feedbackType,
  }) async {
    try {
      print('🔄 Fetching verified feedback from API...');
      
      final queryParams = <String, String>{
        'skip': skip.toString(),
        'limit': limit.toString(),
      };
      
      if (feedbackType != null) {
        queryParams['feedback_type'] = feedbackType;
      }
      
      final uri = Uri.parse('$baseUrl/feedback').replace(queryParameters: queryParams);
      
      final response = await http.get(uri);
      
      print('📡 Feedback API Response Status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        print('✅ Successfully loaded ${data.length} feedback entries');
        return data.cast<Map<String, dynamic>>();
      } else {
        print('❌ Feedback API Error: ${response.statusCode} - ${response.body}');
        throw Exception('Failed to load feedback: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Feedback fetch error: $e');
      throw Exception('Network error: $e');
    }
  }

  /// Test backend connection
  static Future<bool> testConnection() async {
    try {
      print('🧪 Testing backend connection to: $baseUrl/feedback');
      
      final response = await http.get(
        Uri.parse('$baseUrl/feedback'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );
      
      print('🧪 Connection test response: ${response.statusCode}');
      print('🧪 Response body: ${response.body}');
      
      return response.statusCode == 200 || response.statusCode == 404; // 404 is OK if endpoint doesn't exist yet
    } catch (e) {
      print('❌ Backend connection test failed: $e');
      print('❌ Error type: ${e.runtimeType}');
      return false;
    }
  }

  /// Debug method to test the complete feedback flow
  static Future<void> debugFeedbackFlow() async {
    print('🔍 Starting feedback flow debug...');
    print('🌐 Target URL: $baseUrl/feedback');
    
    // Test 1: Basic connectivity test
    print('\n1️⃣ Testing basic connectivity...');
    try {
      final response = await http.get(
        Uri.parse('http://192.168.1.8:8000'),
        headers: {'Content-Type': 'application/json'},
      );
      print('✅ Basic connectivity test: ${response.statusCode}');
    } catch (e) {
      print('❌ Basic connectivity failed: $e');
      print('   - Check if backend server is running');
      print('   - Check if port 8000 is accessible');
      return;
    }
    
    // Test 2: API endpoint test
    print('\n2️⃣ Testing API endpoint...');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/feedback'),
        headers: {'Content-Type': 'application/json'},
      );
      print('✅ API endpoint test: ${response.statusCode}');
      print('📡 Response: ${response.body}');
    } catch (e) {
      print('❌ API endpoint test failed: $e');
      print('   - Check if /api/mobile/feedback endpoint exists');
      print('   - Check backend API routes');
    }
    
    // Test 3: POST request test
    print('\n3️⃣ Testing POST request...');
    try {
      final testData = {
        'user_name': 'Debug Test User',
        'subject': 'Feedback from Debug Test User',
        'message': 'This is a debug test message',
        'feedback_type': 'General Feedback',
        'priority': 'Low',
        'user_email': 'debug@test.com',
      };
      
      print('📤 Sending test data: ${jsonEncode(testData)}');
      
      final response = await http.post(
        Uri.parse('$baseUrl/feedback'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(testData),
      );
      
      print('📡 POST response status: ${response.statusCode}');
      print('📡 POST response body: ${response.body}');
      print('📡 POST response headers: ${response.headers}');
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        print('✅ POST test successful!');
      } else {
        print('❌ POST test failed with status: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ POST test failed: $e');
    }
  }

  /// Simple test method to call from the app
  static Future<void> testFeedbackSubmission() async {
    print('🧪 Testing feedback submission...');
    try {
      final result = await submitFeedback(
        userName: 'Test User',
        subject: 'Feedback from Test User',
        message: 'This is a test message to verify feedback submission works',
        feedbackType: 'General Feedback',
        priority: 'Low',
        userEmail: 'test@example.com',
      );
      print('✅ Test feedback submitted successfully: $result');
    } catch (e) {
      print('❌ Test feedback failed: $e');
    }
  }
}
