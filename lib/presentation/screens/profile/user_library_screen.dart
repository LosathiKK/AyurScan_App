import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ayurscan_app/presentation/navigation/bottom_navigation.dart';
import 'package:ayurscan_app/presentation/screens/auth/sign_in_required_screen.dart';
import 'package:ayurscan_app/presentation/screens/plant_detail/plant_detail_screen.dart';
import 'package:ayurscan_app/data/models/models.dart';
import 'package:ayurscan_app/services/saved_plants_service.dart';
import 'package:ayurscan_app/services/plant_localization_service.dart';
import 'package:ayurscan_app/services/browse_plant_localization_service.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/data/providers/language_provider.dart';
import 'package:ayurscan_app/l10n/app_localizations.dart';

class UserLibraryScreen extends StatefulWidget {
  const UserLibraryScreen({super.key});

  @override
  State<UserLibraryScreen> createState() => _UserLibraryScreenState();
}

class _UserLibraryScreenState extends State<UserLibraryScreen> {
  final user = FirebaseAuth.instance.currentUser;
  final SavedPlantsService _savedPlantsService = SavedPlantsService();
  List<Plant> _savedPlants = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSavedPlants();
  }

  Future<void> _loadSavedPlants() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final savedPlants = await _savedPlantsService.getSavedPlants();
      if (mounted) {
        setState(() {
          _savedPlants = savedPlants;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _refreshSavedPlants() async {
    await _loadSavedPlants();
  }

  @override
  Widget build(BuildContext context) {
    // Check if user is authenticated
    if (user == null) {
      return const SignInRequiredScreen();
    }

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
                
                // Main Content
                Expanded(
                  child: _isLoading
                      ? _buildLoadingState(themeProvider)
                      : _savedPlants.isEmpty
                          ? _buildEmptyState(localizations, themeProvider)
                          : _buildLibraryContent(localizations, currentLanguage),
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
            onTap: () => Navigator.pop(context, true),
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
              localizations.myLibrary,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
          ),
          // Refresh Button
          GestureDetector(
            onTap: _refreshSavedPlants,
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
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.bookmark,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
          ),
        ],
      ),
    );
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
            'Loading your library...',
            style: TextStyle(
              fontSize: 16,
              color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations localizations, ThemeProvider themeProvider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(60),
              ),
              child: const Icon(
                Icons.bookmark_border,
                size: 60,
                color: Color(0xFF53CF1E),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              localizations.yourLibraryIsEmpty,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              localizations.startExploringPlants,
              style: TextStyle(
                fontSize: 16,
                color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const MainPage(initialTab: 1)),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF53CF1E),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                localizations.explorePlants,
                style: const TextStyle(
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

  Widget _buildLibraryContent(AppLocalizations localizations, String currentLanguage) {
    return Column(
      children: [
        // Stats Section
        _buildStatsSection(localizations),
        
        // Plants Grid
        Expanded(
          child: _buildPlantsGrid(currentLanguage),
        ),
      ],
    );
  }

  Widget _buildStatsSection(AppLocalizations localizations) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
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
          Expanded(
            child: _buildStatItem(
              icon: Icons.bookmark,
              label: localizations.savedPlants,
              value: _savedPlants.length.toString(),
              color: const Color(0xFF53CF1E),
            ),
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.grey[300],
          ),
          Expanded(
            child: _buildStatItem(
              icon: Icons.category,
              label: 'Categories',
              value: _getUniqueCategories().length.toString(),
              color: const Color(0xFF2196F3),
            ),
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.grey[300],
          ),
          Expanded(
            child: _buildStatItem(
              icon: Icons.favorite,
              label: 'Favorites',
              value: _savedPlants.length.toString(),
              color: const Color(0xFFE91E63),
            ),
          ),
        ],
      ),
        );
      },
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
          size: 24,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF666666),
          ),
        ),
      ],
    );
  }

  Widget _buildPlantsGrid(String currentLanguage) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: _savedPlants.length,
        itemBuilder: (context, index) {
          final plant = _savedPlants[index];
          return _buildPlantCard(plant, currentLanguage);
        },
      ),
    );
  }

  Widget _buildPlantCard(Plant plant, String currentLanguage) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return GestureDetector(
      onTap: () async {
        // Navigate to plant detail and refresh when returning
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PlantDetailScreen(plant: plant),
          ),
        );
        // Refresh the library when returning from plant detail
        _refreshSavedPlants();
      },
      child: Container(
        decoration: BoxDecoration(
          color: themeProvider.currentTheme.cardColor,
          borderRadius: BorderRadius.circular(16),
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
            // Plant Image
            Expanded(
              flex: 4,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  image: DecorationImage(
                    image: AssetImage(plant.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    // Confidence Badge
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${(plant.confidence * 100).toInt()}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    // Bookmark Icon
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF53CF1E),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.bookmark,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Plant Info
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _getLocalizedPlantName(plant.name, currentLanguage),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: themeProvider.currentTheme.colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      plant.scientificName,
                      style: TextStyle(
                        fontSize: 11,
                        color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                        fontStyle: FontStyle.italic,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    // Categories
                    Expanded(
                      child: Wrap(
                        spacing: 3,
                        runSpacing: 3,
                        children: plant.categories.take(2).map((category) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                            decoration: BoxDecoration(
                              color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              category,
                              style: const TextStyle(
                                fontSize: 9,
                                color: Color(0xFF53CF1E),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
        );
      },
    );
  }

  List<String> _getUniqueCategories() {
    final Set<String> categories = {};
    for (final plant in _savedPlants) {
      categories.addAll(plant.categories);
    }
    return categories.toList();
  }

  String _getLocalizedPlantName(String plantName, String currentLanguage) {
    // First try the main plant localization service (for identified plants)
    final localizedName = PlantLocalizationService.getLocalizedPlantName(plantName, currentLanguage);
    if (localizedName != plantName) {
      return localizedName;
    }
    
    // Then try the browse plant localization service (for browse plants)
    final browseLocalizedName = BrowsePlantLocalizationService.getLocalizedBrowsePlantName(plantName, currentLanguage);
    if (browseLocalizedName != plantName) {
      return browseLocalizedName;
    }
    
    // Fallback to original name if no localization found
    return plantName;
  }
}