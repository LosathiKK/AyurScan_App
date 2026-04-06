import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class ImageBBService {
  // Replace with your ImageBB API key
  static const String _apiKey = '5265502ab1bcd976247a7bcd6222bfc9';
  static const String _uploadUrl = 'https://api.imgbb.com/1/upload';

  /// Upload image to ImageBB and return the image URL
  static Future<String?> uploadImage(XFile imageFile) async {
    try {
      print('🔄 Uploading image to ImageBB...');
      
      // Read the image file
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);
      
      // Prepare the request
      final request = http.MultipartRequest('POST', Uri.parse(_uploadUrl));
      request.fields['key'] = _apiKey;
      request.fields['image'] = base64Image;
      
      // Optional: Add image name
      request.fields['name'] = 'profile_image_${DateTime.now().millisecondsSinceEpoch}';
      
      // Send the request
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(responseBody);
        
        if (jsonResponse['success'] == true) {
          final imageUrl = jsonResponse['data']['url'];
          print('✅ Image uploaded successfully: $imageUrl');
          return imageUrl;
        } else {
          print('❌ ImageBB upload failed: ${jsonResponse['error']['message']}');
          return null;
        }
      } else {
        print('❌ HTTP error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('❌ Error uploading image: $e');
      return null;
    }
  }

  /// Upload image from File object
  static Future<String?> uploadImageFromFile(File imageFile) async {
    try {
      print('🔄 Uploading image file to ImageBB...');
      
      // Read the image file
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);
      
      // Prepare the request
      final request = http.MultipartRequest('POST', Uri.parse(_uploadUrl));
      request.fields['key'] = _apiKey;
      request.fields['image'] = base64Image;
      
      // Optional: Add image name
      request.fields['name'] = 'profile_image_${DateTime.now().millisecondsSinceEpoch}';
      
      // Send the request
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(responseBody);
        
        if (jsonResponse['success'] == true) {
          final imageUrl = jsonResponse['data']['url'];
          print('✅ Image uploaded successfully: $imageUrl');
          return imageUrl;
        } else {
          print('❌ ImageBB upload failed: ${jsonResponse['error']['message']}');
          return null;
        }
      } else {
        print('❌ HTTP error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('❌ Error uploading image: $e');
      return null;
    }
  }

  /// Test ImageBB connection
  static Future<bool> testConnection() async {
    try {
      // Create a simple test image (1x1 pixel)
      final testImage = base64Encode([
        0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
        0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
        0x08, 0x02, 0x00, 0x00, 0x00, 0x90, 0x77, 0x53, 0xDE, 0x00, 0x00, 0x00,
        0x0C, 0x49, 0x44, 0x41, 0x54, 0x08, 0xD7, 0x63, 0xF8, 0x0F, 0x00, 0x00,
        0x01, 0x00, 0x01, 0x00, 0x18, 0xDD, 0x8D, 0xB4, 0x00, 0x00, 0x00, 0x00,
        0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82
      ]);
      
      final request = http.MultipartRequest('POST', Uri.parse(_uploadUrl));
      request.fields['key'] = _apiKey;
      request.fields['image'] = testImage;
      request.fields['name'] = 'test_connection';
      
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(responseBody);
        if (jsonResponse['success'] == true) {
          print('✅ ImageBB connection test successful');
          return true;
        }
      }
      
      print('❌ ImageBB connection test failed');
      return false;
    } catch (e) {
      print('❌ ImageBB connection test error: $e');
      return false;
    }
  }
}
