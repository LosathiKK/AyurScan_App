import 'package:http/http.dart' as http;
import 'dart:convert';

class KnowledgeService {

  static const String baseUrl = 'http://127.0.0.1:8000/api/'; // For real Android device
  // Alternative URLs to try if the primary fails:
  //static const String baseUrl = 'http://localhost:8000/api/mobile';
  //static const String baseUrl = 'http://10.0.2.2:8000/api/mobile'; // For Android emulator
  
  static Future<List<Map<String, dynamic>>> getVerifiedKnowledge() async {
    try {
      print('🔄 Fetching verified knowledge from API...');
      
      final response = await http.get(
        Uri.parse('$baseUrl/knowledge'),
        headers: {'Content-Type': 'application/json'},
      );
      
      print('📡 API Response Status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        print('✅ Successfully loaded ${data.length} knowledge entries');
        return data.cast<Map<String, dynamic>>();
      } else {
        print('❌ API Error: ${response.statusCode} - ${response.body}');
        throw Exception('Failed to load knowledge: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Network error: $e');
      // Provide more specific error messages
      if (e.toString().contains('Failed host lookup') || e.toString().contains('Connection refused')) {
        throw Exception('Cannot connect to server. Please check:\n1. Backend server is running\n2. IP address is correct (currently: $baseUrl)\n3. Device is on the same network');
      } else if (e.toString().contains('timeout')) {
        throw Exception('Connection timeout. Server may be slow or unreachable.');
      } else {
        throw Exception('Network error: $e');
      }
    }
  }

  // Filter knowledge by category
  static List<Map<String, dynamic>> filterByCategory(
    List<Map<String, dynamic>> knowledgeList, 
    String category
  ) {
    if (category == 'All') {
      return knowledgeList;
    }
    
    return knowledgeList.where((knowledge) {
      final knowledgeCategory = knowledge['category']?.toString().toLowerCase() ?? '';
      return knowledgeCategory == category.toLowerCase();
    }).toList();
  }

  // Search knowledge by title or content
  static List<Map<String, dynamic>> searchKnowledge(
    List<Map<String, dynamic>> knowledgeList, 
    String query
  ) {
    if (query.isEmpty) {
      return knowledgeList;
    }
    
    final lowercaseQuery = query.toLowerCase();
    return knowledgeList.where((knowledge) {
      final title = knowledge['title']?.toString().toLowerCase() ?? '';
      final content = knowledge['content']?.toString().toLowerCase() ?? '';
      final author = knowledge['author_name']?.toString().toLowerCase() ?? '';
      
      return title.contains(lowercaseQuery) || 
             content.contains(lowercaseQuery) || 
             author.contains(lowercaseQuery);
    }).toList();
  }

  // Get available categories from knowledge list
  static List<String> getAvailableCategories(List<Map<String, dynamic>> knowledgeList) {
    final categories = <String>{'All'};
    
    for (final knowledge in knowledgeList) {
      final category = knowledge['category']?.toString();
      if (category != null && category.isNotEmpty) {
        categories.add(category);
      }
    }
    
    return categories.toList()..sort();
  }

  // Format date for display
  static String formatDate(String? dateString) {
    if (dateString == null) return 'Unknown date';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return 'Invalid date';
    }
  }

  // Get category color
  static String getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'medicinal':
        return 'red';
      case 'cultivation':
        return 'green';
      case 'identification':
        return 'blue';
      case 'uses':
        return 'orange';
      case 'history':
        return 'purple';
      case 'other':
        return 'grey';
      default:
        return 'green';
    }
  }
}
