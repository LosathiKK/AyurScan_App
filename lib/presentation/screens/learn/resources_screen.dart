import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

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
                _buildTopBar(context, themeProvider),
                
                // Main Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Academic Journals & Publications Section
                          _buildSectionTitle('Academic Journals & Publications', themeProvider),
                          const SizedBox(height: 16),
                          
                          // Resource 1
                          _buildResourceCard(
                            context: context,
                            title: 'Sri Lanka Journal of Indigenous Medicine (SLJIM)',
                            description: 'The official academic journal published by the University of Colombo focusing on indigenous medicine research',
                            accessLink: 'https://cmb.ac.lk/libraries',
                            themeProvider: themeProvider,
                          ),
                          
                          _buildResourceCard(
                            context: context,
                            title: 'International Journal of Ayurveda Research',
                            description: 'Peer-reviewed journal covering research in Ayurvedic medicine and traditional healing practices',
                            accessLink: 'https://www.ijar.in/',
                            themeProvider: themeProvider,
                          ),
                          
                          _buildResourceCard(
                            context: context,
                            title: 'Journal of Ethnopharmacology',
                            description: 'International journal for the publication of original research on the traditional use of plants and other natural products',
                            accessLink: 'https://www.journals.elsevier.com/journal-of-ethnopharmacology',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // Digital Libraries Section
                          _buildSectionTitle('Digital Libraries & Databases', themeProvider),
                          const SizedBox(height: 16),
                          
                          _buildResourceCard(
                            context: context,
                            title: 'National Library of Sri Lanka',
                            description: 'Access to digital collections including traditional medicine manuscripts and historical documents',
                            accessLink: 'https://www.natlib.lk/',
                            themeProvider: themeProvider,
                          ),
                          
                          _buildResourceCard(
                            context: context,
                            title: 'Digital Library of Traditional Knowledge',
                            description: 'Comprehensive database of traditional healing practices and medicinal plant information',
                            accessLink: 'https://www.tkdl.res.in/',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // Online Courses Section
                          _buildSectionTitle('Online Learning Resources', themeProvider),
                          const SizedBox(height: 16),
                          
                          _buildResourceCard(
                            context: context,
                            title: 'Coursera - Ayurveda Courses',
                            description: 'Online courses on Ayurvedic principles, herbal medicine, and traditional healing practices',
                            accessLink: 'https://www.coursera.org/courses?query=ayurveda',
                            themeProvider: themeProvider,
                          ),
                          
                          _buildResourceCard(
                            context: context,
                            title: 'edX - Traditional Medicine Programs',
                            description: 'University-level courses on traditional medicine and integrative healthcare approaches',
                            accessLink: 'https://www.edx.org/learn/traditional-medicine',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // Research Tools Section
                          _buildSectionTitle('Research Tools & Databases', themeProvider),
                          const SizedBox(height: 16),
                          
                          _buildResourceCard(
                            context: context,
                            title: 'PubMed - Traditional Medicine Research',
                            description: 'Medical literature database with extensive coverage of traditional medicine research',
                            accessLink: 'https://pubmed.ncbi.nlm.nih.gov/',
                            themeProvider: themeProvider,
                          ),
                          
                          _buildResourceCard(
                            context: context,
                            title: 'WHO Traditional Medicine Database',
                            description: 'World Health Organization database on traditional medicine practices and research',
                            accessLink: 'https://www.who.int/health-topics/traditional-complementary-and-integrative-medicine',
                            themeProvider: themeProvider,
                          ),
                        ],
                      ),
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

  Widget _buildTopBar(BuildContext context, ThemeProvider themeProvider) {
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
              'Resources',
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
              Icons.library_books,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeProvider themeProvider) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: themeProvider.currentTheme.colorScheme.onSurface,
      ),
    );
  }

  Widget _buildResourceCard({
    required BuildContext context,
    required String title,
    required String description,
    required String accessLink,
    required ThemeProvider themeProvider,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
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
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: themeProvider.currentTheme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: themeProvider.currentTheme.colorScheme.onSurface,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => _openWebsite(context, accessLink),
            icon: const Icon(Icons.open_in_new, size: 16),
            label: const Text('Access Resource'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF53CF1E),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openWebsite(BuildContext context, String url) async {
    try {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open website'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error opening website: $e'),
          backgroundColor: Color(0xFF53CF1E),
        ),
      );
    }
  }
}