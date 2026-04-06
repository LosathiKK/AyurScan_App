import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/presentation/screens/home/home_screen.dart';
import 'package:ayurscan_app/presentation/screens/browse/browse_screen.dart';
import 'package:ayurscan_app/presentation/screens/ar_camera/ar_camera_screen.dart';
import 'package:ayurscan_app/presentation/screens/learn/learn_screen.dart';
import 'package:ayurscan_app/presentation/screens/profile/profile_screen.dart';
import 'package:ayurscan_app/presentation/screens/auth/sign_in_required_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MainPage extends StatefulWidget {
  final int? initialTab;
  
  const MainPage({super.key, this.initialTab});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialTab ?? 0;
  }

  // List of pages to navigate between (excluding AR camera to prevent auto-initialization)
  final List<Widget> _pages = [
    const HomeScreen(),
    const BrowseScreen(),
    const SizedBox(), // Placeholder for camera index
    const LearnScreen(),
    const ProfileScreen(),
  ];

  void _onNavItemTapped(int index) {
    // Handle camera navigation separately to prevent auto-initialization
    if (index == 2) {
      // Navigate to AR camera screen using Navigator.push
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ARCameraScreen(),
        ),
      );
      return;
    }
    
    // Handle profile navigation with authentication check
    if (index == 4) {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        // Navigate to sign in required screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SignInRequiredScreen(),
          ),
        );
        return;
      }
    }
    
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavItemTapped,
      ),
    );
  }
}

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          height: 80,
          decoration: BoxDecoration(
            color: themeProvider.currentTheme.cardColor,
            boxShadow: [
              BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Home Tab - Navigate to Home Screen
          _buildNavItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            label: 'Home',
            index: 0,
            isActive: currentIndex == 0,
          ),
          
          // Browse Tab - Navigate to Browse Screen
          _buildNavItem(
            icon: Icons.search_outlined,
            activeIcon: Icons.search,
            label: 'Browse',
            index: 1,
            isActive: currentIndex == 1,
          ),
          
          // Identify/Camera Tab (Center) - Open Camera
          _buildCameraButton(),
          
          // Learn Tab - Navigate to Learn Screen
          _buildNavItem(
            icon: Icons.book_outlined,
            activeIcon: Icons.book,
            label: 'Learn',
            index: 3,
            isActive: currentIndex == 3,
          ),
          
          // Profile Tab - Navigate to Profile Screen
          _buildNavItem(
            icon: Icons.person_outline,
            activeIcon: Icons.person,
            label: 'Profile',
            index: 4,
            isActive: currentIndex == 4,
          ),
        ],
      ),
        );
      },
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    required bool isActive,
  }) {
    return GestureDetector(
      onTap: () {
        // Handle navigation based on index
        switch (index) {
          case 0: // Home
            onTap(0);
            break;
          case 1: // Browse
            onTap(1);
            break;
          case 3: // Learn
            onTap(3);
            break;
          case 4: // Profile
            onTap(4);
            break;
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return Icon(
                isActive ? activeIcon : icon,
                color: isActive ? const Color(0xFF53CF1E) : themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.6),
                size: 24,
              );
            },
          ),
          const SizedBox(height: 4),
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: isActive ? const Color(0xFF53CF1E) : themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCameraButton() {
    return GestureDetector(
      onTap: () {
        // Handle camera/identify functionality - always navigate to camera
        onTap(2);
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFF53CF1E),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF53CF1E).withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: const Icon(
          Icons.camera_alt,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
