import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../services/knowledge_service.dart';

class SharedKnowledgeScreen extends StatefulWidget {
  const SharedKnowledgeScreen({super.key});

  @override
  State<SharedKnowledgeScreen> createState() => _SharedKnowledgeScreenState();
}

class _SharedKnowledgeScreenState extends State<SharedKnowledgeScreen> {
  String _selectedCategory = 'All';
  List<Map<String, dynamic>> _knowledgeList = [];
  List<Map<String, dynamic>> _filteredKnowledge = [];
  List<String> _categories = ['All'];
  bool _isLoading = true;
  String _errorMessage = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadKnowledge();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadKnowledge() async {
    try {
      if (mounted) {
        setState(() {
          _isLoading = true;
          _errorMessage = '';
        });
      }

      print('🔄 SharedKnowledgeScreen: Loading knowledge data...');
      final knowledge = await KnowledgeService.getVerifiedKnowledge();
      print('✅ SharedKnowledgeScreen: Loaded ${knowledge.length} knowledge entries');
      
      if (mounted) {
        setState(() {
          _knowledgeList = knowledge;
          _categories = KnowledgeService.getAvailableCategories(knowledge);
          _filteredKnowledge = _applyFilters();
          _isLoading = false;
        });
      }
    } catch (e) {
      print('❌ SharedKnowledgeScreen: Error loading knowledge: $e');
      if (mounted) {
        setState(() {
          _errorMessage = 'Failed to load knowledge: $e';
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _refreshKnowledge() async {
    await _loadKnowledge();
  }

  List<Map<String, dynamic>> _applyFilters() {
    var filtered = KnowledgeService.filterByCategory(_knowledgeList, _selectedCategory);
    filtered = KnowledgeService.searchKnowledge(filtered, _searchController.text);
    return filtered;
  }

  void _onCategoryChanged(String category) {
    if (mounted) {
      setState(() {
        _selectedCategory = category;
        _filteredKnowledge = _applyFilters();
      });
    }
  }

  void _onSearchChanged(String query) {
    if (mounted) {
      setState(() {
        _filteredKnowledge = _applyFilters();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          body: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(context, themeProvider),
              
              // Category Filter
              _buildCategoryFilter(themeProvider),
              
              // Main Content
              Expanded(
                child: _buildBody(themeProvider),
              ),
            ],
          ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: themeProvider.currentTheme.dividerColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.arrow_back,
                size: 20,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Shared Knowledge',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: _loadKnowledge,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: themeProvider.currentTheme.dividerColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.refresh,
                    size: 20,
                    color: themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
              ),
              SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.share,
                  size: 20,
                  color: Color(0xFF53CF1E),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter(ThemeProvider themeProvider) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category;
          
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => _onCategoryChanged(category),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected 
                      ? const Color(0xFF53CF1E)
                      : themeProvider.currentTheme.cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected 
                        ? const Color(0xFF53CF1E)
                        : themeProvider.currentTheme.dividerColor,
                  ),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected 
                        ? Colors.white
                        : themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(ThemeProvider themeProvider) {
    if (_isLoading) {
      return _buildLoadingState(themeProvider);
    }

    if (_errorMessage.isNotEmpty) {
      return _buildErrorState(themeProvider);
    }

    return RefreshIndicator(
      onRefresh: _loadKnowledge,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            _buildSearchBar(themeProvider),
            
            const SizedBox(height: 20),
            
            // Knowledge Posts
            _buildKnowledgePosts(themeProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: themeProvider.currentTheme.dividerColor),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.6),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search knowledge posts...',
                hintStyle: TextStyle(
                  color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.6),
                  fontSize: 16,
                ),
                border: InputBorder.none,
              ),
              style: TextStyle(
                color: themeProvider.currentTheme.colorScheme.onSurface,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKnowledgePosts(ThemeProvider themeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _selectedCategory == 'All' 
                  ? 'All Knowledge Posts'
                  : '$_selectedCategory Posts',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
            Text(
              '${_filteredKnowledge.length} posts',
              style: TextStyle(
                fontSize: 14,
                color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Knowledge Posts List
        if (_filteredKnowledge.isEmpty)
          _buildEmptyState(themeProvider)
        else
          ..._filteredKnowledge.map((knowledge) => Column(
            children: [
              _buildKnowledgeCard(knowledge, themeProvider),
              const SizedBox(height: 12),
            ],
          )).toList(),
      ],
    );
  }

  Widget _buildKnowledgeCard(Map<String, dynamic> knowledge, ThemeProvider themeProvider) {
    final category = knowledge['category']?.toString() ?? 'General';
    final categoryColor = _getCategoryColor(category);
    
    return GestureDetector(
      onTap: () => _showKnowledgeDetail(knowledge, themeProvider),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: themeProvider.currentTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: themeProvider.currentTheme.dividerColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: categoryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: categoryColor,
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Title
            Text(
              knowledge['title']?.toString() ?? 'No Title',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
                height: 1.3,
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Author and Date
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 18,
                    color: Color(0xFF666666),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            knowledge['author_name']?.toString() ?? 'Unknown',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: themeProvider.currentTheme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.verified,
                            size: 16,
                            color: Color(0xFF53CF1E),
                          ),
                        ],
                      ),
                      Text(
                        KnowledgeService.formatDate(knowledge['verified_at']),
                        style: TextStyle(
                          fontSize: 12,
                          color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // Content Preview
            Text(
              knowledge['content']?.toString() ?? 'No content available',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                height: 1.4,
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Verified Badge
            Row(
              children: [
                const Icon(
                  Icons.verified,
                  size: 16,
                  color: Color(0xFF53CF1E),
                ),
                const SizedBox(width: 4),
                Text(
                  'Verified',
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color(0xFF53CF1E),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.4),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEngagementItem({
    required IconData icon,
    required int count,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 14,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Medicinal':
        return Colors.red;
      case 'Cultivation':
        return Colors.green;
      case 'Identification':
        return Colors.blue;
      case 'Uses':
        return Colors.orange;
      case 'History':
        return Colors.purple;
      case 'Other':
        return Colors.grey;
      default:
        return const Color(0xFF53CF1E);
    }
  }

  Widget _buildLoadingState(ThemeProvider themeProvider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF53CF1E)),
          ),
          const SizedBox(height: 16),
          Text(
            'Loading verified knowledge...',
            style: TextStyle(
              fontSize: 16,
              color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(ThemeProvider themeProvider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red.withOpacity(0.7),
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load knowledge',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.6),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _loadKnowledge,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF53CF1E),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text(
                'Retry',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(
            Icons.article_outlined,
            size: 64,
            color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            _selectedCategory == 'All' 
                ? 'No knowledge posts yet'
                : 'No $_selectedCategory posts yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _selectedCategory == 'All'
                ? 'Be the first to share your knowledge!'
                : 'No posts found in this category. Try another category or share your knowledge!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.5),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () async {
              final Uri url = Uri.parse(
                'https://docs.google.com/forms/d/e/1FAIpQLSeyzOxU1C3jo_PYaaDgNT6qIF_jQ9UdkHS-aE1-TEZZY0uIug/viewform?usp=header',
              );

              if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                throw Exception('Could not launch $url');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF53CF1E),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text(
              'Share Your Knowledge',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showKnowledgeDetail(Map<String, dynamic> knowledge, ThemeProvider themeProvider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Container(
          decoration: BoxDecoration(
            color: themeProvider.currentTheme.cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: themeProvider.currentTheme.dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        knowledge['title']?.toString() ?? 'No Title',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.currentTheme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: _getCategoryColor(knowledge['category']?.toString() ?? 'General').withOpacity(0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              knowledge['category']?.toString() ?? 'General',
                              style: TextStyle(
                                fontSize: 14,
                                color: _getCategoryColor(knowledge['category']?.toString() ?? 'General'),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.verified, size: 20, color: Color(0xFF53CF1E)),
                          const SizedBox(width: 4),
                          const Text(
                            'Verified',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF53CF1E),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: themeProvider.currentTheme.scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                              child: const Icon(Icons.person, color: Color(0xFF53CF1E)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    knowledge['author_name']?.toString() ?? 'Unknown Author',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: themeProvider.currentTheme.colorScheme.onSurface,
                                    ),
                                  ),
                                  Text(
                                    knowledge['role']?.toString() ?? 'Community Member',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      Text(
                        'Knowledge Content',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.currentTheme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        knowledge['content']?.toString() ?? 'No content available',
                        style: TextStyle(
                          fontSize: 16,
                          color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.8),
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFF53CF1E).withValues(alpha: 0.3)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.admin_panel_settings, color: Color(0xFF53CF1E)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Verified by admin on ${KnowledgeService.formatDate(knowledge['verified_at'])}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF53CF1E),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
