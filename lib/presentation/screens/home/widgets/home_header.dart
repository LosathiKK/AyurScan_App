import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/services/notification_storage.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final userName = user?.displayName ?? '';

    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          // Left side - Greeting and Welcome
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (userName.isNotEmpty)
                  Text(
                    'Hello, $userName',
                    style: TextStyle(
                      fontSize: 14,
                      color: themeProvider.currentTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                if (userName.isNotEmpty)
                  const SizedBox(height: 4),
                Text(
                  'Welcome to AyurScan',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          
          // Right side - Notification and Settings buttons
          Row(
            children: [
              // Notification Button
              Consumer<NotificationStorage>(
                builder: (context, notificationStorage, child) {
                  return Stack(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: themeProvider.currentTheme.cardColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/notification_screen');
                          },
                          icon: const Icon(
                            Icons.notifications_outlined,
                            color: Color(0xFF53CF1E),
                            size: 20,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                      if (notificationStorage.hasUnreadNotifications)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                notificationStorage.unreadCount > 9 ? '9+' : '${notificationStorage.unreadCount}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              
              const SizedBox(width: 12),
              
              // Settings Button
              // Container(
              //   width: 40,
              //   height: 40,
              //   decoration: BoxDecoration(
              //     color: Colors.white,
              //     borderRadius: BorderRadius.circular(12),
              //     boxShadow: [
              //       BoxShadow(
              //         color: Colors.black.withOpacity(0.1),
              //         blurRadius: 8,
              //         offset: const Offset(0, 2),
              //       ),
              //     ],
              //   ),
              //   child: IconButton(
              //     onPressed: () {
              //       Navigator.push(
              //         context, 
              //         MaterialPageRoute(builder: (context) => const SettingsScreen()),
              //       );// TODO: Navigate to settings
              //     },
              //     icon: const Icon(
              //       Icons.settings_outlined,
              //       color: Color(0xFF53CF1E),
              //       size: 20,
              //     ),
              //     padding: EdgeInsets.zero,
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
      },
    );
  }
}
