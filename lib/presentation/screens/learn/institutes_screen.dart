import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';

class InstitutesScreen extends StatefulWidget {
  const InstitutesScreen({super.key});

  @override
  State<InstitutesScreen> createState() => _InstitutesScreenState();
}

class _InstitutesScreenState extends State<InstitutesScreen> {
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
                
                // Main Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Institute 1
                          _buildInstituteCard(
                            name: 'Faculty of Indigenous Medicine',
                            location: 'Rajagiriya, Sri Lanka',
                            description: 'The Faculty of Indigenous Medicine (FIM) is Sri Lanka\'s premier higher education institute for Ayurveda, Unani, Indigenous Medicine. It offers undergratuate and postgraduate programs, research opportunities, and advanced clinical training in traditional medicine.',
                            websiteUrl: 'https://fim.cmb.ac.lk/',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Institute 2
                          _buildInstituteCard(
                            name: 'Institute of Indigenous Medicine',
                            location: 'Peradeniya, Sri Lanka',
                            description: 'The Institute of Indigenous Medicine at the University of Peradeniya offers comprehensive programs in Ayurveda and traditional medicine. It focuses on research, clinical practice, and preserving traditional healing methods.',
                            websiteUrl: 'https://www.pdn.ac.lk/',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Institute 3
                          _buildInstituteCard(
                            name: 'Gampaha Wickramarachchi Ayurveda Institute',
                            location: 'Gampaha, Sri Lanka',
                            description: 'A specialized institute offering undergraduate and postgraduate programs in Ayurveda medicine. Known for its clinical training and research in traditional healing practices.',
                            websiteUrl: 'https://www.gwi.ac.lk/',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Institute 4
                          _buildInstituteCard(
                            name: 'Sri Lanka Ayurvedic Medical College',
                            location: 'Colombo, Sri Lanka',
                            description: 'One of the oldest institutions for Ayurveda education in Sri Lanka. Offers comprehensive programs in traditional medicine with modern clinical facilities.',
                            websiteUrl: 'https://www.slamc.edu.lk/',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Institute 5
                          _buildInstituteCard(
                            name: 'Kotelawala Defence University - Ayurveda Department',
                            location: 'Ratmalana, Sri Lanka',
                            description: 'The Ayurveda department at KDU offers specialized programs combining traditional medicine with modern healthcare practices. Focuses on military and civilian healthcare.',
                            websiteUrl: 'https://www.kdu.ac.lk/',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Institute 6
                          _buildInstituteCard(
                            name: 'South Eastern University - Ayurveda Faculty',
                            location: 'Oluvil, Sri Lanka',
                            description: 'The Faculty of Ayurveda at South Eastern University provides quality education in traditional medicine with emphasis on research and community health.',
                            websiteUrl: 'https://www.seu.ac.lk/',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Institute 7
                          _buildInstituteCard(
                            name: 'University of Ruhuna - Ayurveda Department',
                            location: 'Matara, Sri Lanka',
                            description: 'Offers undergraduate programs in Ayurveda with modern clinical training facilities. Focuses on southern region healthcare needs.',
                            websiteUrl: 'https://www.ruh.ac.lk/',
                            themeProvider: themeProvider,
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Institute 8
                          _buildInstituteCard(
                            name: 'Eastern University - Ayurveda Studies',
                            location: 'Batticaloa, Sri Lanka',
                            description: 'The Ayurveda studies program at Eastern University provides education in traditional medicine with focus on eastern region healthcare.',
                            websiteUrl: 'https://www.esn.ac.lk/',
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
              'Ayurveda Institutes',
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
              Icons.school,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstituteCard({
    required String name,
    required String location,
    required String description,
    required String websiteUrl,
    required ThemeProvider themeProvider,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF53CF1E).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.school,
                  color: Color(0xFF53CF1E),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: themeProvider.currentTheme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 16,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          location,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: themeProvider.currentTheme.colorScheme.onSurface,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => _openWebsite(websiteUrl),
            icon: const Icon(Icons.open_in_new, size: 16),
            label: const Text('Visit Website'),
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

  Future<void> _openWebsite(String url) async {
    try {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not open website'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      print('Error opening website: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error opening website: $e'),
            backgroundColor: Color(0xFF53CF1E),
            duration: Duration(seconds: 5),
          ),
        );
      }
    }
  }
}