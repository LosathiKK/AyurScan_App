import 'package:ayurscan_app/presentation/navigation/bottom_navigation.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/services/notification_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize notification storage
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notificationStorage = Provider.of<NotificationStorage>(context, listen: false);
      notificationStorage.initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, NotificationStorage>(
      builder: (context, themeProvider, notificationStorage, child) {
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          body: SafeArea(
            child: Column(
              children: [
                // Top Bar
                _buildTopBar(context, themeProvider, notificationStorage),
                
                // Content
                Expanded(
                  child: _buildContent(context, themeProvider, notificationStorage),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopBar(BuildContext context, ThemeProvider themeProvider, NotificationStorage notificationStorage) {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Notifications',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
                if (notificationStorage.unreadCount > 0)
                  Text(
                    '${notificationStorage.unreadCount} unread',
                    style: TextStyle(
                      fontSize: 12,
                      color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
              ],
            ),
          ),
          if (notificationStorage.hasUnreadNotifications)
            GestureDetector(
              onTap: () => notificationStorage.markAllAsRead(),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF53CF1E),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Mark All Read',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF53CF1E).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.notifications,
              size: 20,
              color: Color(0xFF53CF1E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, ThemeProvider themeProvider, NotificationStorage notificationStorage) {
    if (notificationStorage.notifications.isEmpty) {
      return _buildEmptyState(themeProvider);
    }

    return _buildNotificationsList(notificationStorage, themeProvider);
  }

  Widget _buildEmptyState(ThemeProvider themeProvider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: 64,
            color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'No Notification',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: themeProvider.currentTheme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'You can access this screen from the notification icon on the home screen.',
            style: TextStyle(
              fontSize: 14,
              color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsList(NotificationStorage notificationStorage, ThemeProvider themeProvider) {
    return RefreshIndicator(
      onRefresh: () async {
        await notificationStorage.initialize();
      },
      color: const Color(0xFF53CF1E),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notificationStorage.notifications.length,
        itemBuilder: (context, index) {
          final notification = notificationStorage.notifications[index];
          return _buildNotificationCard(notification, themeProvider, notificationStorage);
        },
      ),
    );
  }

  Widget _buildNotificationCard(RemoteMessage message, ThemeProvider themeProvider, NotificationStorage notificationStorage) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF53CF1E).withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            if (message.messageId != null) {
              notificationStorage.markAsRead(message.messageId!);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with icon
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF53CF1E).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.notifications_active,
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
                            'Push Notification',
                            style: TextStyle(
                              fontSize: 12,
                              color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            _formatTimestamp(message.data['timestamp'] ?? DateTime.now().toIso8601String()),
                            style: TextStyle(
                              fontSize: 12,
                              color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        if (message.messageId != null) {
                          notificationStorage.deleteNotification(message.messageId!);
                        }
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        size: 20,
                        color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.5),
                      ),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Title
                if (message.notification?.title != null)
                  Text(
                    message.notification!.title!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: themeProvider.currentTheme.colorScheme.onSurface,
                    ),
                  ),
                
                const SizedBox(height: 8),
                
                // Body
                if (message.notification?.body != null)
                  Text(
                    message.notification!.body!,
                    style: TextStyle(
                      fontSize: 14,
                      color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.8),
                      height: 1.4,
                    ),
                  ),
                
                const SizedBox(height: 12),
                
                // Data payload (if any)
                if (message.data.isNotEmpty && message.data.length > 1) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: themeProvider.currentTheme.dividerColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Additional Data:',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: themeProvider.currentTheme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ...message.data.entries
                            .where((entry) => entry.key != 'timestamp')
                            .map((entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 2),
                              child: Text(
                                '${entry.key}: ${entry.value}',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: themeProvider.currentTheme.colorScheme.onSurface.withOpacity(0.7),
                                  fontFamily: 'monospace',
                                ),
                              ),
                            )),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }


  String _formatTimestamp(String timestampString) {
    try {
      final timestamp = DateTime.parse(timestampString);
      final now = DateTime.now();
      final difference = now.difference(timestamp);

      if (difference.inDays > 0) {
        return '${difference.inDays}d ago';
      } else if (difference.inHours > 0) {
        return '${difference.inHours}h ago';
      } else if (difference.inMinutes > 0) {
        return '${difference.inMinutes}m ago';
      } else {
        return 'Just now';
      }
    } catch (e) {
      return 'Just now';
    }
  }
}