import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/data/providers/language_provider.dart';
import 'package:ayurscan_app/l10n/app_localizations.dart';

class AboutAyurScanScreen extends StatelessWidget {
  const AboutAyurScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        final localizations = AppLocalizations.of(context)!;
        final currentLanguage = languageProvider.currentLocale.languageCode;
        
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          appBar: _buildAppBar(context, localizations, themeProvider),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(localizations, themeProvider, currentLanguage),
                const SizedBox(height: 30),
                _buildAppInfo(localizations, themeProvider, currentLanguage),
                const SizedBox(height: 30),
                _buildFeatures(localizations, themeProvider, currentLanguage),
                const SizedBox(height: 30),
                _buildTechnology(localizations, themeProvider, currentLanguage),
                const SizedBox(height: 30),
                _buildContact(localizations, themeProvider, currentLanguage),
                const SizedBox(height: 30),
                _buildVersion(localizations, themeProvider),
              ],
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations localizations, ThemeProvider themeProvider) {
    return AppBar(
      title: Text(
        localizations.about,
        style: TextStyle(
          color: themeProvider.currentTheme.colorScheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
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
    );
  }

  Widget _buildHeader(AppLocalizations localizations, ThemeProvider themeProvider, String currentLanguage) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF53CF1E),
            Color(0xFF4CAF50),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF53CF1E).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/logo/app_logo.png',
                width: 80,
                height: 80,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'AyurScan',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _getLocalizedSubtitle(currentLanguage),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAppInfo(AppLocalizations localizations, ThemeProvider themeProvider, String currentLanguage) {
    return _buildSection(
      title: _getLocalizedTitle('appInfo', currentLanguage),
      content: _getLocalizedContent('appInfo', currentLanguage),
      icon: Icons.info_outline,
      themeProvider: themeProvider,
    );
  }

  Widget _buildFeatures(AppLocalizations localizations, ThemeProvider themeProvider, String currentLanguage) {
    return _buildSection(
      title: _getLocalizedTitle('features', currentLanguage),
      content: _getLocalizedContent('features', currentLanguage),
      icon: Icons.star_outline,
      themeProvider: themeProvider,
    );
  }

  Widget _buildTechnology(AppLocalizations localizations, ThemeProvider themeProvider, String currentLanguage) {
    return _buildSection(
      title: _getLocalizedTitle('technology', currentLanguage),
      content: _getLocalizedContent('technology', currentLanguage),
      icon: Icons.smartphone,
      themeProvider: themeProvider,
    );
  }

  Widget _buildContact(AppLocalizations localizations, ThemeProvider themeProvider, String currentLanguage) {
    return _buildSection(
      title: _getLocalizedTitle('contact', currentLanguage),
      content: _getLocalizedContent('contact', currentLanguage),
      icon: Icons.contact_mail_outlined,
      themeProvider: themeProvider,
    );
  }

  Widget _buildVersion(AppLocalizations localizations, ThemeProvider themeProvider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: themeProvider.currentTheme.dividerColor,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info,
            color: themeProvider.currentTheme.colorScheme.primary,
            size: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizations.appVersion,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '1.0.0',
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
    );
  }

  Widget _buildSection({
    required String title,
    required String content,
    required IconData icon,
    required ThemeProvider themeProvider,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: themeProvider.currentTheme.dividerColor,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: themeProvider.currentTheme.colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  String _getLocalizedSubtitle(String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        return 'ආයුර්වේද ශාක හඳුනාගැනීමේ යෙදුම';
      default:
        return 'Ayurvedic Plant Identification App';
    }
  }

  String _getLocalizedTitle(String key, String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        switch (key) {
          case 'appInfo':
            return 'යෙදුම ගැන';
          case 'features':
            return 'විශේෂාංග';
          case 'technology':
            return 'තාක්ෂණය';
          case 'contact':
            return 'සම්බන්ධතා';
          default:
            return key;
        }
      default:
        switch (key) {
          case 'appInfo':
            return 'About the App';
          case 'features':
            return 'Key Features';
          case 'technology':
            return 'Technology';
          case 'contact':
            return 'Contact Us';
          default:
            return key;
        }
    }
  }

  String _getLocalizedContent(String key, String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        switch (key) {
          case 'appInfo':
            return 'AyurScan යනු ආයුර්වේද ශාක හඳුනාගැනීම සඳහා නිර්මාණය කරන ලද නවීන ජංගම යෙදුමකි. මෙම යෙදුම AI තාක්ෂණය භාවිතා කරමින් ඔබේ ජංගම දුරකථනයෙන් ශාක හඳුනාගත හැකිය.';
          case 'features':
            return '• AI-පදනම් ශාක හඳුනාගැනීම\n• ආයුර්වේද තොරතුරු සහ ගුණාංග\n• පුද්ගලික ශාක පුස්තකාලය\n• සිංහල සහ ඉංග්‍රීසි භාෂා සහාය\n• AR කැමරා අභිලාෂය';
          case 'technology':
            return '• TensorFlow Lite මොඩල\n• Flutter හරස් වේදිකා\n• Firebase බැක්එන්ඩ්\n• ARCore සහාය\n• ජංගම දුරකථන AI';
          case 'contact':
            return 'ප්‍රශ්න හෝ යෝජනා සඳහා අප හා සම්බන්ධ වන්න:\n\nEmail: sanalikk01@gmail.com';
          default:
            return key;
        }
      default:
        switch (key) {
          case 'appInfo':
            return 'AyurScan is a modern mobile application designed for Ayurvedic plant identification. This app uses AI technology to help you identify plants directly from your mobile device camera.';
          case 'features':
            return '• AI-powered plant identification\n• Ayurvedic information and properties\n• Personal plant library\n• Sinhala and English language support\n• AR camera functionality';
          case 'technology':
            return '• TensorFlow Lite models\n• Flutter cross-platform\n• Firebase backend\n• ARCore support\n• Mobile AI processing';
          case 'contact':
            return 'For questions or suggestions, please contact us:\n\nEmail: sanalikk01@gmail.com';
          default:
            return key;
        }
    }
  }
}
