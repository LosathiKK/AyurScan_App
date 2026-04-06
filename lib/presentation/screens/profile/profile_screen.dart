import 'package:ayurscan_app/presentation/navigation/bottom_navigation.dart';
import 'package:ayurscan_app/presentation/screens/profile/edit_profile_screen.dart';
import 'package:ayurscan_app/presentation/screens/profile/user_library_screen.dart';
import 'package:ayurscan_app/presentation/widgets/dialogs/logout_dialog.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ayurscan_app/presentation/screens/settings/settings_screen.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/data/models/user_profile.dart';
import 'package:ayurscan_app/services/user_profile_service.dart';
import 'package:ayurscan_app/services/saved_plants_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final user = FirebaseAuth.instance.currentUser;
  final UserProfileService _profileService = UserProfileService();
  final SavedPlantsService _savedPlantsService = SavedPlantsService();
  UserProfile? _userProfile;
  bool _isLoading = true;
  int _savedPlantsCount = 0;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      // Load user profile
      final profile = await _profileService.getCurrentUserProfile();
      
      // Load saved plants count
      final savedPlants = await _savedPlantsService.getSavedPlants();
      
      setState(() {
        _userProfile = profile;
        _savedPlantsCount = savedPlants.length;
        _isLoading = false;
      });
    } catch (e) {
      // Error loading user data: $e
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(),
            
                // Main Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // User Profile Banner
                        _buildProfileBanner(),
                        
                        const SizedBox(height: 20),
                        
                        // Interactive Menu Items
                        _buildMenuItems(),
                        
                        const SizedBox(height: 20),
                        
                        // Logout Button
                        _buildLogoutButton(),
                        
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

  Widget _buildHeader() {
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
                  'Profile',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
              ),
              GestureDetector(
                onTap: _navigateToSettings,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF53CF1E).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.settings,
                    size: 20,
                    color: Color(0xFF53CF1E),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileBanner() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          width: double.infinity,
          color: const Color.fromARGB(255, 139, 188, 117),
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Column(
            children: [
              // Profile Picture with Edit Icon
              Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: ClipOval(
                      child: _userProfile?.profileImageUrl != null
                          ? Image.network(
                              _userProfile!.profileImageUrl!,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[300],
                                  child: const Icon(
                                    Icons.person,
                                    size: 50,
                                    color: Colors.white,
                                  ),
                                );
                              },
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  ),
                                );
                              },
                            )
                          : Container(
                              color: Colors.grey[300],
                              child: const Icon(
                                Icons.person,
                                size: 50,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () async {
                        final result = await Navigator.push(
                          context, 
                          MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                        );
                        // Refresh profile data if user made changes
                        if (result == true) {
                          _loadUserData();
                        }
                      },
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 0, 0, 0),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // User Name
              _isLoading 
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(
                    _userProfile?.displayName ?? user?.displayName ?? 'User',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              
              const SizedBox(height: 8),
              
              // User Email
              Text(
                _userProfile?.email ?? user?.email ?? 'No email',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // User Role
              Text(
                _userProfile?.role ?? 'Ayurvedic Student',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuItems() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: themeProvider.currentTheme.cardColor,
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 20),
              
              // My Library
              _buildMenuItem(
                icon: Icons.library_books,
                title: 'My Library',
                subtitle: _savedPlantsCount == 0 
                    ? 'No saved plants' 
                    : '$_savedPlantsCount ${_savedPlantsCount == 1 ? 'item' : 'items'}',
                onTap: () async {
                  final result = await Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => const UserLibraryScreen()),
                  );
                  // Refresh saved plants count when returning from library
                  if (result == true) {
                    _loadUserData();
                  }
                },
              ),
              
              Divider(height: 1, color: themeProvider.currentTheme.dividerColor),
              
              // Share Knowledge
              _buildMenuItem(
                icon: Icons.share,
                title: 'Share Knowledge',
                subtitle: 'Contribute plant information',
                onTap: _navigateToShareKnowledge,
              ),
              
              Divider(height: 1, color: themeProvider.currentTheme.dividerColor),
              
              // Settings
              _buildMenuItem(
                icon: Icons.settings,
                title: 'Settings',
                subtitle: 'App preferences and settings',
                onTap: _navigateToSettings,
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return ListTile(
          onTap: onTap,
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFDBF0CF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF53CF1E),
              size: 20,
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
              color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ) : null,
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: Color(0xFF53CF1E),
            size: 16,
          ),
        );
      },
    );
  }


  Widget _buildLogoutButton() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _showLogoutDialog,
              icon: const Icon(
                Icons.logout,
                color: Colors.red,
                size: 20,
              ),
              label: const Text(
                'Logout',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: themeProvider.currentTheme.cardColor,
                foregroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Colors.red, width: 1),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        );
      },
    );
  }

  // Action methods
  Future<void> _navigateToShareKnowledge() async {
    final Uri formUrl = Uri.parse(
      "https://docs.google.com/forms/d/e/1FAIpQLSeyzOxU1C3jo_PYaaDgNT6qIF_jQ9UdkHS-aE1-TEZZY0uIug/viewform?usp=header",
    );

    if (!await launchUrl(formUrl, mode: LaunchMode.externalApplication)) {
      // Show error if link can't be opened
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open Google Form.'),
            backgroundColor: Color(0xFF53CF1E),
          ),
        );
      }
    }
  }

  void _navigateToSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SettingsScreen()),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const LogoutDialog();
      },
    );
  }


  @override
  void dispose() {
    super.dispose();
  }
}