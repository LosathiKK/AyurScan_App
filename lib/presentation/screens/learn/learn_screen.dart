import 'package:ayurscan_app/presentation/navigation/bottom_navigation.dart';
import 'package:ayurscan_app/presentation/screens/learn/ayurveda_tips_screen.dart';
import 'package:ayurscan_app/presentation/screens/learn/institutes_screen.dart';
import 'package:ayurscan_app/presentation/screens/learn/resources_screen.dart';
import 'package:ayurscan_app/presentation/screens/learn/shared_knowledge_screen.dart';
import 'package:ayurscan_app/presentation/screens/auth/sign_in_required_screen.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(context),
            
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Ayurvedic Tips Section
                    _buildAyurvedicTipsSection(context),
                    
                    const SizedBox(height: 24),
                    
                    // Institutes Section
                    _buildInstitutesSection(context),
                    
                    const SizedBox(height: 24),
                    
                    // Resources Section
                    _buildResourcesSection(context, themeProvider),
                    
                    const SizedBox(height: 24),
                    
                    // Shared Knowledge Section
                    _buildSharedKnowledgeSection(context, themeProvider),
                    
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

  Widget _buildHeader(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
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
              Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => const MainPage()),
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
              'Learn Ayurveda',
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
              Icons.book,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
          ),
        ],
      ),
    );
      },
    );
  }

  Widget _buildAyurvedicTipsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // const Text(
              //   'Ayurvedic Tips',
              //   style: TextStyle(
              //     fontSize: 18,
              //     fontWeight: FontWeight.bold,
              //     color: Color(0xFF333333),
              //   ),
              // ),
              // GestureDetector(
              //   onTap: () {
              //     Navigator.push(
              //       context, 
              //       MaterialPageRoute(builder: (context) => AyurvedaTipsScreen()),
              //     );
              //   },
              //   child: const Text(
              //     'See All >',
              //     style: TextStyle(
              //       fontSize: 14,
              //       fontWeight: FontWeight.w600,
              //       color: Color(0xFF53CF1E),
              //     ),
              //   ),
              // ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: AssetImage('assets/images/landscapes/learn_ayurveda.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daily Ayurveda',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tips for balanced living',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Discover daily practices and remedies from ancient Ayurvedic wisdom to enhance your wellbeing and maintain balance in your life.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      // onPressed: () => _navigateToAyurvedicTips(),
                      onPressed: () {
                        Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => const AyurvedaTipsScreen()),
                        );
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
                        'Explore Tips',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstitutesSection(context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Institutes in Sri Lanka',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: themeProvider.currentTheme.colorScheme.onSurface,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => InstitutesScreen()),);
                    },
                    child: const Text(
                      'View More',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF53CF1E),
                      ),
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildInstituteCard(
            image: 'assets/images/institutes/uoc.png',
            name: 'Faculty of Indigenous Medicine',
            location: 'Rajagiriya, Sri Lanka',
            onTap: () => _openWebsite(context, 'https://fim.cmb.ac.lk/'),
          ),
          const SizedBox(height: 12),
          _buildInstituteCard(
            image: 'assets/images/institutes/GWUIM.png',
            name: 'Gampaha Wickramarachchi University of Indigenous Medicine',
            location: 'Yakkala, Gampaha District',
            onTap: () => _openWebsite(context, 'https://gwu.ac.lk/'),
          ),
          const SizedBox(height: 12),
          _buildInstituteCard(
            image: 'assets/images/institutes/AA.png',
            name: 'Adhitya Ayurveda Hospital & Treatment Center',
            location: 'Anuradhapura',
            onTap: () => _openWebsite(context, 'https://www.adhityaayurveda.com/'),
          ),
        ],
      ),
    );
      },
    );
  }

  Widget _buildInstituteCard({
    required String image,
    required String name,
    required String location,
    required VoidCallback onTap,
  }) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: themeProvider.currentTheme.cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: themeProvider.currentTheme.dividerColor),
            ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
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
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: themeProvider.currentTheme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location,
                    style: TextStyle(
                      fontSize: 12,
                      color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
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

  Widget _buildResourcesSection(context, ThemeProvider themeProvider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Resources',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: themeProvider.currentTheme.colorScheme.onSurface,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ResourcesScreen()),);
                },
                child: const Text(
                  'Browse All',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF53CF1E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ..._buildRandomResources(context, themeProvider),
        ],
      ),
    );
  }

  Widget _buildResourceItem({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required ThemeProvider themeProvider,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: themeProvider.currentTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: themeProvider.currentTheme.dividerColor),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF53CF1E),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.description,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: themeProvider.currentTheme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Color(0xFF53CF1E),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSharedKnowledgeSection(BuildContext context, ThemeProvider themeProvider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Shared Knowledge',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: themeProvider.currentTheme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          _buildKnowledgePreview(context, themeProvider),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton(
              onPressed: () async {
                // Check if user is authenticated
                final user = FirebaseAuth.instance.currentUser;
                if (user == null) {
                  // Show sign in required screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignInRequiredScreen(),
                    ),
                  );
                  return;
                }
                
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
          ),
        ],
      ),
    );
  }

  Widget _buildKnowledgePreview(BuildContext context, ThemeProvider themeProvider) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SharedKnowledgeScreen(),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: themeProvider.currentTheme.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: themeProvider.currentTheme.dividerColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.article_outlined,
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
                        'Community Knowledge',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.currentTheme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Discover verified knowledge shared by our community',
                        style: TextStyle(
                          fontSize: 12,
                          color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF53CF1E),
                  size: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKnowledgePost({
    required String title,
    required String author,
    required String date,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 16,
                    color: Color(0xFF666666),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  author,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Navigation methods
  void _navigateToAyurvedicTips() {
    // TODO: Navigate to ayurvedic tips screen
  }

  void _navigateToInstitutes() {
    // TODO: Navigate to institutes screen
  }

  void _navigateToResources() {
    // TODO: Navigate to resources screen
  }

  void _openResource(String resourceName) {
    // TODO: Open resource
  }

  Future<void> _openWebsite(BuildContext context, String url) async {
    print('Attempting to open URL: $url');
    
    try {
      final Uri uri = Uri.parse(url);
      
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open website: $url'),
            backgroundColor: Color(0xFF53CF1E),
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

  List<Widget> _buildRandomResources(BuildContext context, ThemeProvider themeProvider) {
    // Define all available resources
    final List<Map<String, String>> allResources = [
      {
        'title': 'Sri Lanka Journal of Indigenous Medicine (SLJIM)',
        'subtitle': 'Academic Journal • University of Colombo',
        'url': 'https://cmb.ac.lk/libraries',
      },
      {
        'title': 'Faculty of Indigenous Medicine Digital Library',
        'subtitle': 'E-books • Digital Collection',
        'url': 'https://lib.fim.cmb.ac.lk/index.php/e-books/',
      },
      {
        'title': 'Institute of Indigenous Medicine Library Catalog',
        'subtitle': 'Online Catalog • Traditional Medicine',
        'url': 'http://opac.iim.cmb.ac.lk/',
      },
      {
        'title': 'Medicinal Plants Used in Traditional Medicine in Sri Lanka',
        'subtitle': 'Research Article • Hindawi',
        'url': 'https://www.hindawi.com/journals/ecam/2019/2321961/',
      },
      {
        'title': 'The Traditional System of Medicine in Sri Lanka',
        'subtitle': 'Academic Paper • PubMed',
        'url': 'https://pubmed.ncbi.nlm.nih.gov/7464187/',
      },
      {
        'title': 'Sri Lankan Medical Manuscripts - An Untapped Source',
        'subtitle': 'Research Communication • PubMed',
        'url': 'https://pubmed.ncbi.nlm.nih.gov/22556558/',
      },
      {
        'title': 'Western and Ayurvedic Systems of Medicine in Sri Lanka',
        'subtitle': 'Research Paper • Open Access',
        'url': 'https://core.ac.uk/download/pdf/275906991.pdf',
      },
      {
        'title': 'Use of Ayurveda and Sri Lankan Traditional Medicine for Healing',
        'subtitle': 'Case Study • NCBI',
        'url': 'https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6148049/',
      },
      {
        'title': 'Ayurveda and Wellness Tourism in Sri Lanka',
        'subtitle': 'Research Paper • ResearchGate',
        'url': 'https://www.researchgate.net/publication/375720664_Ayurveda_and_Wellness_Tourism_in_Sri_Lanka_An_Evaluation',
      },
      {
        'title': 'Approaches to Market Traditional Ayurvedic Products in Sri Lanka',
        'subtitle': 'Business Research • IJBMI',
        'url': 'https://www.ijbmi.org/papers/Vol(11)8/M1108120125.pdf',
      },
    ];

    // Shuffle the list and take first 3
    final shuffledResources = List.from(allResources);
    shuffledResources.shuffle(Random());
    final selectedResources = shuffledResources.take(3).toList();

    // Build widgets for selected resources
    List<Widget> widgets = [];
    for (int i = 0; i < selectedResources.length; i++) {
      widgets.add(
        _buildResourceItem(
          title: selectedResources[i]['title']!,
          subtitle: selectedResources[i]['subtitle']!,
          onTap: () => _openWebsite(context, selectedResources[i]['url']!),
          themeProvider: themeProvider,
        ),
      );
      
      if (i < selectedResources.length - 1) {
        widgets.add(const SizedBox(height: 8));
      }
    }

    return widgets;
  }

  // void _shareKnowledge() {
  //   // TODO: Share knowledge functionality
  // }
}