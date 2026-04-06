import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';

class AyurvedaTipsScreen extends StatefulWidget {
  const AyurvedaTipsScreen({super.key});

  @override
  State<AyurvedaTipsScreen> createState() => _AyurvedaTipsScreenState();
}

class _AyurvedaTipsScreenState extends State<AyurvedaTipsScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Skin Care',
    'Cooking',
    'Medicine',
    'Wellness',
    'Beauty',
    'Digestive Health',
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                // Top Bar
                _buildTopBar(themeProvider),
                
                // Category Filter
                _buildCategoryFilter(themeProvider),
                
                // Tips Content
                Expanded(
                  child: _buildTipsContent(themeProvider),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopBar(ThemeProvider themeProvider) {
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
              'Ayurveda Tips',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF53CF1E).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.spa,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter(ThemeProvider themeProvider) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category;
          
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected 
                    ? const Color(0xFF53CF1E) 
                    : themeProvider.currentTheme.cardColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected 
                      ? const Color(0xFF53CF1E) 
                      : Colors.grey.shade300,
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
          );
        },
      ),
    );
  }

  Widget _buildTipsContent(ThemeProvider themeProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_selectedCategory == 'All' || _selectedCategory == 'Skin Care')
            _buildCategorySection('Skin Care', _getSkinCareTips(), themeProvider),
          
          if (_selectedCategory == 'All' || _selectedCategory == 'Cooking')
            _buildCategorySection('Cooking', _getCookingTips(), themeProvider),
          
          if (_selectedCategory == 'All' || _selectedCategory == 'Medicine')
            _buildCategorySection('Medicine', _getMedicineTips(), themeProvider),
          
          if (_selectedCategory == 'All' || _selectedCategory == 'Wellness')
            _buildCategorySection('Wellness', _getWellnessTips(), themeProvider),
          
          if (_selectedCategory == 'All' || _selectedCategory == 'Beauty')
            _buildCategorySection('Beauty', _getBeautyTips(), themeProvider),
          
          if (_selectedCategory == 'All' || _selectedCategory == 'Digestive Health')
            _buildCategorySection('Digestive Health', _getDigestiveTips(), themeProvider),
        ],
      ),
    );
  }

  Widget _buildCategorySection(String title, List<Map<String, dynamic>> tips, ThemeProvider themeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: themeProvider.currentTheme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 16),
        ...tips.map((tip) => _buildTipCard(tip, themeProvider)).toList(),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildTipCard(Map<String, dynamic> tip, ThemeProvider themeProvider) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tip['title'],
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: themeProvider.currentTheme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tip['description'],
            style: TextStyle(
              fontSize: 14,
              color: themeProvider.currentTheme.colorScheme.onSurface,
            ),
          ),
          if (tip['benefits'] != null) ...[
            const SizedBox(height: 8),
            Text(
              'Benefits: ${tip['benefits']}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getSkinCareTips() {
    return [
      {
        'title': 'Turmeric Face Mask',
        'description': 'Mix turmeric powder with honey and apply on face. Leave for 15 minutes and wash.',
        'benefits': 'Reduces inflammation, brightens skin, and fights acne',
      },
      {
        'title': 'Aloe Vera Gel',
        'description': 'Apply fresh aloe vera gel on skin daily for natural moisturizing.',
        'benefits': 'Hydrates skin, reduces sunburn, and promotes healing',
      },
    ];
  }

  List<Map<String, dynamic>> _getCookingTips() {
    return [
      {
        'title': 'Use Fresh Herbs',
        'description': 'Add fresh basil, mint, and coriander to your dishes for better flavor and health benefits.',
        'benefits': 'Improves digestion and adds essential nutrients',
      },
      {
        'title': 'Spice Combinations',
        'description': 'Use traditional spice blends like garam masala, turmeric, and cumin in cooking.',
        'benefits': 'Enhances taste and provides medicinal properties',
      },
    ];
  }

  List<Map<String, dynamic>> _getMedicineTips() {
    return [
      {
        'title': 'Ginger Tea',
        'description': 'Boil fresh ginger slices in water for 10 minutes. Add honey and drink warm.',
        'benefits': 'Relieves cold, cough, and improves digestion',
      },
      {
        'title': 'Tulsi (Holy Basil)',
        'description': 'Chew 2-3 fresh tulsi leaves daily or make tea with dried leaves.',
        'benefits': 'Boosts immunity and reduces stress',
      },
    ];
  }

  List<Map<String, dynamic>> _getWellnessTips() {
    return [
      {
        'title': 'Morning Routine',
        'description': 'Wake up early, drink warm water, and practice gentle stretching or yoga.',
        'benefits': 'Improves energy levels and overall well-being',
      },
      {
        'title': 'Meditation',
        'description': 'Practice 10-15 minutes of meditation daily for mental peace.',
        'benefits': 'Reduces stress and improves focus',
      },
    ];
  }

  List<Map<String, dynamic>> _getBeautyTips() {
    return [
      {
        'title': 'Coconut Oil Hair Care',
        'description': 'Massage warm coconut oil into scalp and hair. Leave for 30 minutes before washing.',
        'benefits': 'Nourishes hair, prevents hair fall, and adds shine',
      },
      {
        'title': 'Rose Water Toner',
        'description': 'Use rose water as a natural toner after cleansing your face.',
        'benefits': 'Balances skin pH and provides natural fragrance',
      },
    ];
  }

  List<Map<String, dynamic>> _getDigestiveTips() {
    return [
      {
        'title': 'Fennel Seeds',
        'description': 'Chew a teaspoon of fennel seeds after meals for better digestion.',
        'benefits': 'Reduces bloating and improves digestive health',
      },
      {
        'title': 'Ginger Lemon Water',
        'description': 'Boil ginger slices in water, add lemon juice and honey. Drink warm in the morning.',
        'benefits': 'Stimulates digestion, detoxifies, and boosts metabolism',
      },
    ];
  }
}