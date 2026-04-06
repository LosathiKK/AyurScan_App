import 'package:ayurscan_app/presentation/screens/news/news_events_screen.dart';
import 'package:ayurscan_app/presentation/screens/learn/ayurveda_tips_screen.dart';
import 'package:ayurscan_app/presentation/screens/profile/user_library_screen.dart';
import 'package:ayurscan_app/presentation/screens/image_upload/image_upload_screen.dart';
import 'package:ayurscan_app/presentation/screens/browse/browse_screen.dart';
import 'package:ayurscan_app/presentation/screens/auth/sign_in_required_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ayurscan_app/presentation/screens/home/widgets/home_header.dart';
import 'package:ayurscan_app/presentation/widgets/image_carousel.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final isRegisteredUser = user != null;

    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          body: SafeArea(
        child: Column(
          children: [
            // Header
            const HomeHeader(),
            
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Banner/Carousel Section
                    _buildBannerSection(),
                    
                    const SizedBox(height: 24),
                    
                    // Feature Grid Section
                    _buildFeatureGrid(),
                    
                    const SizedBox(height: 24),
          
                    // Recent Views Section (only for registered users)
                    if (isRegisteredUser) _buildRecentViewsSection(),
                    
                    const SizedBox(height: 16),
                    
                    // News & Events Section
                    _buildNewsEventsSection(),
                    
                    const SizedBox(height: 8),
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

  Widget _buildBannerSection() {
    // Define your carousel items with your landscape images
    final List<CarouselItem> carouselItems = [
      const CarouselItem(
        imagePath: 'assets/images/landscapes/l_img1.jpg',
        title: 'Medicinal Herbs',
        subtitle: 'Discover the power of nature',
      ),
      const CarouselItem(
        imagePath: 'assets/images/landscapes/l_img2.jpg',
        title: 'Ayurvedic Plants',
        subtitle: 'Traditional healing wisdom',
      ),
      const CarouselItem(
        imagePath: 'assets/images/landscapes/l_img3.jpg',
        title: 'Herbal Remedies',
        subtitle: 'Natural solutions for wellness',
      ),
      const CarouselItem(
        imagePath: 'assets/images/landscapes/l_img4.jpg',
        title: 'Plant Identification',
        subtitle: 'Learn to identify medicinal plants',
      ),
      const CarouselItem(
        imagePath: 'assets/images/landscapes/l_img5.jpg',
        title: 'Ayurvedic Conference 2023',
        subtitle: 'Join us for the latest research',
      ),
      const CarouselItem(
        imagePath: 'assets/images/landscapes/l_img6.jpg',
        title: 'Research Findings',
        subtitle: 'Latest discoveries in herbal medicine',
      ),
    ];

    return ImageCarousel(
      items: carouselItems,
      height: 200,
      autoPlay: true,
      autoPlayInterval: const Duration(seconds: 4),
    );
  }

  Widget _buildFeatureGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: themeProvider.currentTheme.colorScheme.onSurface,
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.4,
            children: [
              _buildFeatureCard(
                icon: Icons.upload,
                title: 'Upload Image',
                subtitle: 'Scan plants with your camera',
                onTap: () => _openCamera(),
              ),
              _buildFeatureCard(
                icon: Icons.book,
                title: 'Ayurveda Tips',
                subtitle: 'Learn about herbal remedies',
                // onTap: () => _navigateToAyurvedaTips(),
                onTap: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => const AyurvedaTipsScreen()),
                  );
                },
              ),
              _buildFeatureCard(
                icon: Icons.library_books,
                title: 'My Library',
                subtitle: 'Your saved herbs',
                onTap: () {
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
                  
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => const UserLibraryScreen()),
                  );
                },
              ),
              _buildFeatureCard(
                icon: Icons.share,
                title: 'Share Knowledge',
                subtitle: 'Contribute to our database',
                onTap: _openGoogleForm,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: themeProvider.currentTheme.cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: themeProvider.currentTheme.dividerColor,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF53CF1E),
                size: 20,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 1),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 10,
                color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
      },
    );
  }

  Widget _buildRecentViewsSection() {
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
                    'Recent Views',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: themeProvider.currentTheme.colorScheme.onSurface,
                    ),
                  ),
              // GestureDetector(
              //   onTap: () => _navigateToUserLibrary(),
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
          const SizedBox(height: 10),
          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              itemBuilder: (context, index) {
                final plants = [
                  {
                    'image': 'assets/images/plants/tulsi.jpg',
                    'name': 'Tulsi',
                    'scientificName': 'Ocimum sanctum',
                  },
                  {
                    'image': 'assets/images/plants/turmeric.jpg',
                    'name': 'Turmeric',
                    'scientificName': 'Curcuma longa',
                  },
                  {
                    'image': 'assets/images/plants/aloevera.jpg',
                    'name': 'Aloe Vera',
                    'scientificName': 'Aloe barbadensis',
                  },
                ];
                
                final plant = plants[index];
                return _buildRecentViewCard(
                  image: plant['image']!,
                  name: plant['name']!,
                  scientificName: plant['scientificName']!,
                );
              },
            ),
          ),
        ],
      ),
    );
      },
    );
  }

  Widget _buildRecentViewCard({
    required String image,
    required String name,
    required String scientificName,
  }) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return GestureDetector(
          onTap: () => _navigateToPlantDetails(name, scientificName, image),
          child: Container(
            width: 100,
            margin: const EdgeInsets.only(right: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              name,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: themeProvider.currentTheme.colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 1),
            Text(
              scientificName,
              style: TextStyle(
                fontSize: 8,
                color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                fontStyle: FontStyle.italic,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 7,
                  color: Color(0xFF666666),
                ),
                const SizedBox(width: 2),
                const Expanded(
                  child: Text(
                    'Recently viewed',
                    style: TextStyle(
                      fontSize: 6,
                      color: Color(0xFF666666),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
      },
    );
  }

  Widget _buildNewsEventsSection() {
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
                    'News & Events',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: themeProvider.currentTheme.colorScheme.onSurface,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => const NewsEventsScreen()),
                      );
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
              // Ayur EX 2024 Preview Card
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => const NewsEventsScreen()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: themeProvider.currentTheme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: themeProvider.currentTheme.dividerColor,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF53CF1E), Color(0xFF45B017)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Icon(
                          Icons.event,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'EXHIBITION',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF53CF1E),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Ayur EX 2024 - International Research Expo',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: themeProvider.currentTheme.colorScheme.onSurface,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'May 3-5, 2024 • BMICH, Colombo',
                              style: TextStyle(
                                fontSize: 12,
                                color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.5),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }




  void _openCamera() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ImageUploadScreen(),
      ),
    );
  }

  // void _navigateToAyurvedaTips() {
  //   // TODO: Navigate to ayurveda tips screen
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(
  //       content: Text('Ayurveda Tips screen will be implemented soon!'),
  //       backgroundColor: Color(0xFF53CF1E),
  //     ),
  //   );
  // }

  // void _navigateToUserLibrary() {
  //   // TODO: Navigate to user library screen
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(
  //       content: Text('User Library screen will be implemented soon!'),
  //       backgroundColor: Color(0xFF53CF1E),
  //     ),
  //   );
  // }

  // void _openGoogleForm() {
  //   // TODO: Open Google Form
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(
  //       content: Text('Google Form will be connected soon!'),
  //       backgroundColor: Color(0xFF53CF1E),
  //     ),
  //   );
  // }

  Future<void> _openGoogleForm() async {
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
  }

  void _navigateToPlantDetails(String name, String scientificName, String image) {
    // Navigate to browse screen where users can find the plant details
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BrowseScreen(),
      ),
    );
  }



  // void _navigateToNewsEvents() {
  //   // TODO: Navigate to news events screen
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(
  //       content: Text('News & Events screen will be implemented soon!'),
  //       backgroundColor: Color(0xFF53CF1E),
  //     ),
  //   );
  // }
}