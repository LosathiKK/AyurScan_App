import 'package:flutter/material.dart';
import 'package:ayurscan_app/presentation/navigation/bottom_navigation.dart';
import '../../../data/plants/plants_data.dart';
import '../../../data/models/models.dart';
import '../../../services/browse_plant_localization_service.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/data/providers/language_provider.dart';
import 'package:ayurscan_app/l10n/app_localizations.dart';
import '../plant_detail/plant_detail_screen.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  String _selectedFilter = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _filters = [
    'All',
    'Immunity',
    'Digestive',
    'Skin',
    'Mental Health',
    'Respiratory',
  ];

  List<Map<String, dynamic>> get _herbs => [
    tulsiData,
    ashwagandhaData,
    turmericData,
    aloeveraData,
    gingerData,
    licoriceData,
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        final localizations = AppLocalizations.of(context)!;
        final currentLanguage = languageProvider.currentLocale.languageCode;
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                // Top Bar
                _buildTopBar(localizations, themeProvider),
            
            // Search and Filter Section
            _buildSearchAndFilterSection(localizations, themeProvider, currentLanguage),
            
            // Herb Grid
            Expanded(
              child: _buildHerbGrid(currentLanguage),
            ),
          ],
        ),
      ),
    );
      },
    );
  }

  Widget _buildTopBar(AppLocalizations localizations, ThemeProvider themeProvider) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: themeProvider.currentTheme.cardColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              // Since this is tab navigation, go to home tab
              Navigator.pushReplacement(
                context, 
                MaterialPageRoute(builder: (context) => const MainPage()),
              );
            },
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
              localizations.browseHerbs,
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
              color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.search,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilterSection(AppLocalizations localizations, ThemeProvider themeProvider, String currentLanguage) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              // Search Bar
              Container(
                height: 50,
                decoration: BoxDecoration(
                  color: themeProvider.currentTheme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: themeProvider.currentTheme.dividerColor),
                ),
            child: Row(
              children: [
                const SizedBox(width: 16),
                Icon(
                  Icons.search,
                  color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    style: TextStyle(
                      color: themeProvider.currentTheme.colorScheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: localizations.searchHerbs,
                      hintStyle: TextStyle(
                        color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                        fontSize: 16,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: () => _showFilterOptions(),
                  child: const Icon(
                    Icons.filter_list,
                    color: Color(0xFF666666),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
              ],
            ),
          ),
          
          const SizedBox(height: 10),
          
          // Filter Buttons
          SizedBox(
            height: 35,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters.map((filter) {
                  final isSelected = _selectedFilter == filter;
                  final localizedFilters = BrowsePlantLocalizationService.getLocalizedFilterCategories(currentLanguage);
                  final displayFilter = localizedFilters[filter] ?? filter;
                  
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                        right: filter == _filters.last ? 0 : 10,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFF53CF1E) : themeProvider.currentTheme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected ? const Color(0xFF53CF1E) : themeProvider.currentTheme.dividerColor,
                        ),
                      ),
                      child: Text(
                        displayFilter,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? Colors.white : themeProvider.currentTheme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
      },
    );
  }

  Widget _buildHerbGrid(String currentLanguage) {
    final filteredHerbs = _selectedFilter == 'All' 
        ? _herbs 
        : _herbs.where((herb) => herb['category'] == _selectedFilter).toList();

          return Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
        itemCount: filteredHerbs.length,
        itemBuilder: (context, index) {
          final herb = filteredHerbs[index];
          return _buildHerbCard(herb, currentLanguage);
        },
      ),
    );
  }

  Widget _buildHerbCard(Map<String, dynamic> herb, String currentLanguage) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        final localizations = AppLocalizations.of(context)!;
        return Container(
          decoration: BoxDecoration(
            color: themeProvider.currentTheme.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: themeProvider.currentTheme.dividerColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with Category Tag
          Stack(
            children: [
              Container(
                 width: double.infinity,
                 height: 100,
                 decoration: BoxDecoration(
                   borderRadius: const BorderRadius.only(
                     topLeft: Radius.circular(16),
                     topRight: Radius.circular(16),
                   ),
                   image: DecorationImage(
                     image: AssetImage(herb['image']),
                     fit: BoxFit.cover,
                   ),
                 ),
               ),
              // Category Tag
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF53CF1E),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    BrowsePlantLocalizationService.getLocalizedBrowsePlantCategory(herb['name'], currentLanguage).isNotEmpty
                        ? BrowsePlantLocalizationService.getLocalizedBrowsePlantCategory(herb['name'], currentLanguage)
                        : herb['category'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // Herb Information
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  BrowsePlantLocalizationService.getLocalizedBrowsePlantName(herb['name'], currentLanguage),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  herb['scientificName'],
                  style: TextStyle(
                    fontSize: 11,
                    color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                    fontStyle: FontStyle.italic,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _viewHerbDetails(herb),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF53CF1E),
                      side: const BorderSide(color: Color(0xFF53CF1E)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 6),
                    ),
                    child: Text(
                      localizations.viewDetails,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
      },
    );
  }

  Plant _convertToPlant(Map<String, dynamic> herb) {
    return Plant(
      id: herb['name'].toLowerCase().replaceAll(' ', '_'),
      name: herb['name'],
      scientificName: herb['scientificName'],
      commonName: herb['commonName'],
      description: herb['description'],
      medicinalUses: herb['medicinalUses'],
      cultivationTips: herb['cultivationTips'],
      imageUrl: herb['image'],
      categories: [herb['category']],
      properties: herb['properties'],
      confidence: 1.0, // Default confidence for browse plants
    );
  }

  void _viewHerbDetails(Map<String, dynamic> herb) {
    final plant = _convertToPlant(herb);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlantDetailScreen(plant: plant),
      ),
    );
  }

  void _showFilterOptions() {
    final localizations = AppLocalizations.of(context)!;
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    final currentLanguage = languageProvider.currentLocale.languageCode;
    final localizedFilters = BrowsePlantLocalizationService.getLocalizedFilterCategories(currentLanguage);
    
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 2,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              localizations.filterByCategory,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 20),
            ..._filters.map((filter) => ListTile(
              title: Text(
                localizedFilters[filter] ?? filter,
                style: TextStyle(
                  color: _selectedFilter == filter 
                      ? const Color(0xFF53CF1E) 
                      : const Color(0xFF333333),
                  fontWeight: _selectedFilter == filter 
                      ? FontWeight.w600 
                      : FontWeight.normal,
                ),
              ),
              trailing: _selectedFilter == filter 
                  ? const Icon(
                      Icons.check,
                      color: Color(0xFF53CF1E),
                    )
                  : null,
              onTap: () {
                setState(() {
                  _selectedFilter = filter;
                });
                Navigator.pop(context);
              },
            )),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}