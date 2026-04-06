import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/models.dart';
import '../../../services/saved_plants_service.dart';
import '../../../services/plant_localization_service.dart';
import '../auth/sign_in_required_screen.dart';
import '../../../data/providers/theme_provider.dart';
import '../../../data/providers/language_provider.dart';
import '../../../l10n/app_localizations.dart';

class PlantDetailScreen extends StatefulWidget {
  final Plant plant;

  const PlantDetailScreen({
    super.key,
    required this.plant,
  });

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  final SavedPlantsService _savedPlantsService = SavedPlantsService();
  bool _isSaved = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _checkIfSaved();
  }

  Future<void> _checkIfSaved() async {
    final isSaved = await _savedPlantsService.isPlantSaved(widget.plant.id);
    if (mounted) {
      setState(() {
        _isSaved = isSaved;
      });
    }
  }

  Future<void> _toggleSave() async {
    if (!_savedPlantsService.isUserAuthenticated) {
      // Show sign in required screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SignInRequiredScreen(),
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      bool success;
      if (_isSaved) {
        success = await _savedPlantsService.removePlant(widget.plant.id);
        if (success) {
          setState(() {
            _isSaved = false;
          });
          _showSnackBar(AppLocalizations.of(context)!.plantRemoved, Colors.orange);
        }
      } else {
        success = await _savedPlantsService.savePlant(widget.plant);
        if (success) {
          setState(() {
            _isSaved = true;
          });
          _showSnackBar(AppLocalizations.of(context)!.plantSaved, Colors.green);
        }
      }

      if (!success) {
        _showSnackBar(
          _isSaved ? AppLocalizations.of(context)!.removeFailed : AppLocalizations.of(context)!.saveFailed,
          Colors.red,
        );
      }
    } catch (e) {
      _showSnackBar(AppLocalizations.of(context)!.errorOccurred, Colors.red);
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        final localizations = AppLocalizations.of(context)!;
        final currentLanguage = languageProvider.currentLocale.languageCode;
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          appBar: AppBar(
            title: Text(PlantLocalizationService.getLocalizedPlantName(widget.plant.name, currentLanguage)),
            backgroundColor: themeProvider.currentTheme.cardColor,
            foregroundColor: themeProvider.currentTheme.colorScheme.onSurface,
            elevation: 0,
        leading: IconButton(
          icon: Container(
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
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // Save/Unsave Button
          IconButton(
            onPressed: _isLoading ? null : _toggleSave,
            icon: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF53CF1E)),
                    ),
                  )
                : Icon(
                    _isSaved ? Icons.bookmark : Icons.bookmark_border,
                    color: _isSaved ? const Color(0xFF53CF1E) : const Color(0xFF666666),
                    size: 24,
                  ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plant Image
            Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(widget.plant.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  // Confidence Badge
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: widget.plant.isHighConfidence 
                            ? Colors.green 
                            : widget.plant.isMediumConfidence 
                                ? Colors.orange 
                                : Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        widget.plant.confidencePercentage,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Plant Information
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Plant Name
                    Text(
                      PlantLocalizationService.getLocalizedPlantName(widget.plant.name, currentLanguage),
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: themeProvider.currentTheme.colorScheme.onSurface,
                      ),
                    ),
                  
                  if (widget.plant.scientificName.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      PlantLocalizationService.getLocalizedPlantScientificName(widget.plant.name, currentLanguage).isNotEmpty
                          ? PlantLocalizationService.getLocalizedPlantScientificName(widget.plant.name, currentLanguage)
                          : widget.plant.scientificName,
                      style: TextStyle(
                        fontSize: 18,
                        fontStyle: FontStyle.italic,
                        color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                  
                  const SizedBox(height: 20),
                  
                  // Description
                  _buildInfoSection(
                    localizations.description,
                    PlantLocalizationService.getLocalizedPlantDescription(widget.plant.name, currentLanguage).isNotEmpty
                        ? PlantLocalizationService.getLocalizedPlantDescription(widget.plant.name, currentLanguage)
                        : widget.plant.description,
                    Icons.info_outline,
                    themeProvider,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Medicinal Uses
                  _buildInfoSection(
                    localizations.medicinalUses,
                    PlantLocalizationService.getLocalizedPlantMedicinalUses(widget.plant.name, currentLanguage).isNotEmpty
                        ? PlantLocalizationService.getLocalizedPlantMedicinalUses(widget.plant.name, currentLanguage)
                        : widget.plant.medicinalUses,
                    Icons.medical_services,
                    themeProvider,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Cultivation Tips
                  _buildInfoSection(
                    localizations.cultivationTips,
                    PlantLocalizationService.getLocalizedPlantCultivationTips(widget.plant.name, currentLanguage).isNotEmpty
                        ? PlantLocalizationService.getLocalizedPlantCultivationTips(widget.plant.name, currentLanguage)
                        : widget.plant.cultivationTips,
                    Icons.eco,
                    themeProvider,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Categories
                  if (widget.plant.categories.isNotEmpty) ...[
                    _buildCategoriesSection(localizations, currentLanguage, themeProvider),
                    const SizedBox(height: 20),
                  ],
                  
                  // Properties
                  if (widget.plant.properties.isNotEmpty) ...[
                    _buildPropertiesSection(localizations, currentLanguage, themeProvider),
                    const SizedBox(height: 20),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
      },
    );
  }

  Widget _buildInfoSection(String title, String content, IconData icon, ThemeProvider themeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: const Color(0xFF53CF1E),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: TextStyle(
            fontSize: 16,
            color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesSection(AppLocalizations localizations, String currentLanguage, ThemeProvider themeProvider) {
    final localizedCategories = PlantLocalizationService.getLocalizedPlantCategories(widget.plant.name, currentLanguage);
    final categoriesToShow = localizedCategories.isNotEmpty ? localizedCategories : widget.plant.categories;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.category,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
            const SizedBox(width: 8),
            Text(
              localizations.categories,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: categoriesToShow.map((category) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF53CF1E).withValues(alpha: 0.3),
                ),
              ),
              child: Text(
                category,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF53CF1E),
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPropertiesSection(AppLocalizations localizations, String currentLanguage, ThemeProvider themeProvider) {
    final localizedProperties = PlantLocalizationService.getLocalizedPlantProperties(widget.plant.name, currentLanguage);
    final propertiesToShow = localizedProperties.isNotEmpty ? localizedProperties : widget.plant.properties;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.settings,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
            const SizedBox(width: 8),
            Text(
              localizations.properties,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...propertiesToShow.entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 100,
                  child: Text(
                    '${entry.key}:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: themeProvider.currentTheme.colorScheme.onSurface,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    entry.value.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}
