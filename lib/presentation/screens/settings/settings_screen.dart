import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/data/providers/language_provider.dart';
import 'package:ayurscan_app/l10n/app_localizations.dart';
import 'package:ayurscan_app/presentation/screens/settings/about_ayurscan.dart';
import 'package:ayurscan_app/presentation/screens/settings/privacy_policy_screen.dart';
import 'package:ayurscan_app/presentation/screens/profile/feedback_form_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        final localizations = AppLocalizations.of(context)!;
        
    return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(localizations, themeProvider),

                const SizedBox(height: 26),
                
                // Main Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Dark Mode Card
                        _buildDarkModeCard(localizations, themeProvider),
                        
                        const SizedBox(height: 20),
                        
                        // Language Card
                        _buildLanguageCard(localizations, themeProvider, languageProvider),
                        
                        const SizedBox(height: 20),
                        
                        // About, Privacy Policy, App Version
                        _buildInfoSection(localizations, themeProvider, languageProvider),
                        
                        const SizedBox(height: 20),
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

  Widget _buildHeader(AppLocalizations localizations, ThemeProvider themeProvider) {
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
              localizations.settings,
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
              Icons.settings,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDarkModeCard(AppLocalizations localizations, ThemeProvider themeProvider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: themeProvider.currentTheme.dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: themeProvider.currentTheme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: themeProvider.isDarkMode ? const Color(0xFF53CF1E) : const Color(0xFFFFB74D),
                  size: 24,
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.darkMode,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: themeProvider.currentTheme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Switch between light and dark themes',
                      style: TextStyle(
                        fontSize: 14,
                        color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Theme Selector
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => themeProvider.setThemeMode(false),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: !themeProvider.isDarkMode 
                          ? const Color(0xFF53CF1E) 
                          : themeProvider.currentTheme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: !themeProvider.isDarkMode 
                            ? const Color(0xFF53CF1E) 
                            : themeProvider.currentTheme.dividerColor,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Light',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: !themeProvider.isDarkMode 
                              ? Colors.white 
                              : themeProvider.currentTheme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(width: 12),
              
              Expanded(
                child: GestureDetector(
                  onTap: () => themeProvider.setThemeMode(true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: themeProvider.isDarkMode 
                          ? const Color(0xFF53CF1E) 
                          : themeProvider.currentTheme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: themeProvider.isDarkMode 
                            ? const Color(0xFF53CF1E) 
                            : themeProvider.currentTheme.dividerColor,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Dark',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: themeProvider.isDarkMode 
                              ? Colors.white 
                              : themeProvider.currentTheme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageCard(AppLocalizations localizations, ThemeProvider themeProvider, LanguageProvider languageProvider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: themeProvider.currentTheme.dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: themeProvider.currentTheme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.language,
                  color: Color(0xFF2196F3),
                  size: 24,
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.language,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: themeProvider.currentTheme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Select your preferred language',
                      style: TextStyle(
                        fontSize: 14,
                        color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Language Buttons
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _selectLanguage('en'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: languageProvider.currentLocale.languageCode == 'en' 
                          ? const Color(0xFF53CF1E) 
                          : themeProvider.currentTheme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        localizations.english,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: languageProvider.currentLocale.languageCode == 'en' 
                              ? Colors.white 
                              : themeProvider.currentTheme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(width: 12),
              
              Expanded(
                child: GestureDetector(
                  onTap: () => _selectLanguage('si'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: languageProvider.currentLocale.languageCode == 'si' 
                          ? const Color(0xFF53CF1E) 
                          : themeProvider.currentTheme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        localizations.sinhala,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: languageProvider.currentLocale.languageCode == 'si' 
                              ? Colors.white 
                              : themeProvider.currentTheme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget _buildInfoSection(AppLocalizations localizations, ThemeProvider themeProvider, LanguageProvider languageProvider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: themeProvider.currentTheme.dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // About AyurScan
          _buildInfoItem(
            icon: Icons.info,
            iconColor: const Color(0xFF2196F3),
            title: localizations.about,
            onTap: () => _navigateToAbout(),
            themeProvider: themeProvider,
          ),
          
          Divider(height: 1, color: themeProvider.currentTheme.dividerColor),
          
          // Privacy Policy
          _buildInfoItem(
            icon: Icons.privacy_tip,
            iconColor: const Color(0xFFF44336),
            title: localizations.privacyPolicy,
            onTap: () => _navigateToPrivacyPolicy(),
            themeProvider: themeProvider,
          ),
          
          Divider(height: 1, color: themeProvider.currentTheme.dividerColor),
          
          // Send Feedback
          _buildInfoItem(
            icon: Icons.feedback,
            iconColor: const Color(0xFF53CF1E),
            title: _getLocalizedTitle('sendFeedback', languageProvider.currentLocale.languageCode),
            subtitle: _getLocalizedSubtitle('sendFeedback', languageProvider.currentLocale.languageCode),
            onTap: () => _navigateToFeedback(),
            themeProvider: themeProvider,
          ),
          
          Divider(height: 1, color: themeProvider.currentTheme.dividerColor),
          
          // App Version
          _buildInfoItem(
            icon: Icons.code,
            iconColor: const Color(0xFF9E9E9E),
            title: localizations.appVersion,
            subtitle: 'v1.0.0 (Build 2023.09.01)',
            onTap: null, // No navigation for version info
            themeProvider: themeProvider,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    required ThemeProvider themeProvider,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: themeProvider.currentTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: iconColor,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: themeProvider.currentTheme.colorScheme.onSurface,
        ),
      ),
      subtitle: subtitle != null ? Text(
        subtitle,
        style: TextStyle(
          fontSize: 14,
          color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
        ),
      ) : null,
      trailing: onTap != null ? const Icon(
        Icons.arrow_forward_ios,
        color: Color(0xFF53CF1E),
        size: 16,
      ) : null,
    );
  }

  // Action methods

  void _selectLanguage(String languageCode) {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    languageProvider.changeLanguage(languageCode);
    
    // Show feedback to user
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Language changed to ${languageProvider.getLanguageName(languageCode)}'),
        backgroundColor: const Color(0xFF53CF1E),
      ),
    );
  }


  void _navigateToAbout() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AboutAyurScanScreen(),
      ),
    );
  }

  void _navigateToPrivacyPolicy() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PrivacyPolicyScreen(),
      ),
    );
  }

  void _navigateToFeedback() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FeedbackFormScreen(),
      ),
    );
  }

  String _getLocalizedTitle(String key, String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        switch (key) {
          case 'sendFeedback':
            return 'ප්‍රතිචාරය යවන්න';
          default:
            return key;
        }
      default:
        switch (key) {
          case 'sendFeedback':
            return 'Send Feedback';
          default:
            return key;
        }
    }
  }

  String _getLocalizedSubtitle(String key, String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        switch (key) {
          case 'sendFeedback':
            return 'අපව වැඩිදියුණු කිරීමට උදව් කරන්න';
          default:
            return '';
        }
      default:
        switch (key) {
          case 'sendFeedback':
            return 'Help us improve the app';
          default:
            return '';
        }
    }
  }
}