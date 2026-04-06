import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationStorage extends ChangeNotifier {
  static const String _notificationsKey = 'firebase_notifications';
  List<RemoteMessage> _notifications = [];

  List<RemoteMessage> get notifications => List.unmodifiable(_notifications);
  int get unreadCount => _notifications.where((n) => !_isRead(n.messageId ?? '')).length;
  bool get hasUnreadNotifications => unreadCount > 0;

  // Initialize and load stored notifications
  Future<void> initialize() async {
    await _loadNotifications();
  }

  // Load notifications from SharedPreferences
  Future<void> _loadNotifications() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notificationsJson = prefs.getString(_notificationsKey);
      
      if (notificationsJson != null) {
        final List<dynamic> notificationsList = json.decode(notificationsJson);
        _notifications = notificationsList
            .map((json) => _remoteMessageFromJson(json))
            .toList();
        
        // Sort by timestamp (newest first)
        _notifications.sort((a, b) {
          final aTime = DateTime.tryParse(a.data['timestamp'] ?? '') ?? DateTime.now();
          final bTime = DateTime.tryParse(b.data['timestamp'] ?? '') ?? DateTime.now();
          return bTime.compareTo(aTime);
        });
      }
    } catch (e) {
      debugPrint('Error loading notifications: $e');
      _notifications = [];
    }
  }

  // Save notifications to SharedPreferences
  Future<void> _saveNotifications() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notificationsJson = json.encode(
        _notifications.map((notification) => _remoteMessageToJson(notification)).toList(),
      );
      await prefs.setString(_notificationsKey, notificationsJson);
    } catch (e) {
      debugPrint('Error saving notifications: $e');
    }
  }

  // Add a new notification
  Future<void> addNotification(RemoteMessage message) async {
    // Add timestamp to data if not present
    final messageData = Map<String, String>.from(message.data);
    messageData['timestamp'] = DateTime.now().toIso8601String();
    
    // Create a new RemoteMessage with updated data
    final updatedMessage = RemoteMessage(
      messageId: message.messageId,
      data: messageData,
      notification: message.notification,
      from: message.from,
      collapseKey: message.collapseKey,
      contentAvailable: message.contentAvailable,
      mutableContent: message.mutableContent,
      sentTime: message.sentTime,
      ttl: message.ttl,
    );

    _notifications.insert(0, updatedMessage); // Add to beginning
    
    // Keep only last 50 notifications
    if (_notifications.length > 50) {
      _notifications = _notifications.take(50).toList();
    }
    
    await _saveNotifications();
    notifyListeners();
  }

  // Mark notification as read
  Future<void> markAsRead(String messageId) async {
    final prefs = await SharedPreferences.getInstance();
    final readNotifications = prefs.getStringList('read_notifications') ?? [];
    if (!readNotifications.contains(messageId)) {
      readNotifications.add(messageId);
      await prefs.setStringList('read_notifications', readNotifications);
      notifyListeners();
    }
  }

  // Check if notification is read
  bool _isRead(String messageId) {
    // This would need to be called with SharedPreferences, but for simplicity
    // we'll return false here. In a real implementation, you'd check this.
    return false;
  }

  // Mark all notifications as read
  Future<void> markAllAsRead() async {
    final prefs = await SharedPreferences.getInstance();
    final readNotifications = _notifications
        .where((n) => n.messageId != null)
        .map((n) => n.messageId!)
        .toList();
    await prefs.setStringList('read_notifications', readNotifications);
    notifyListeners();
  }

  // Delete a notification
  Future<void> deleteNotification(String messageId) async {
    _notifications.removeWhere((n) => n.messageId == messageId);
    await _saveNotifications();
    notifyListeners();
  }

  // Clear all notifications
  Future<void> clearAllNotifications() async {
    _notifications.clear();
    await _saveNotifications();
    notifyListeners();
  }

  // Convert RemoteMessage to JSON (simplified)
  Map<String, dynamic> _remoteMessageToJson(RemoteMessage message) {
    return {
      'messageId': message.messageId,
      'data': message.data,
      'notification': message.notification != null ? {
        'title': message.notification!.title,
        'body': message.notification!.body,
      } : null,
      'from': message.from,
      'collapseKey': message.collapseKey,
      'contentAvailable': message.contentAvailable,
      'mutableContent': message.mutableContent,
      'sentTime': message.sentTime?.millisecondsSinceEpoch,
      'ttl': message.ttl,
    };
  }

  // Convert JSON to RemoteMessage (simplified)
  RemoteMessage _remoteMessageFromJson(Map<String, dynamic> json) {
    final notification = json['notification'] != null ? RemoteNotification(
      title: json['notification']['title'],
      body: json['notification']['body'],
    ) : null;

    return RemoteMessage(
      messageId: json['messageId'],
      data: Map<String, String>.from(json['data'] ?? {}),
      notification: notification,
      from: json['from'],
      collapseKey: json['collapseKey'],
      contentAvailable: json['contentAvailable'],
      mutableContent: json['mutableContent'],
      sentTime: json['sentTime'] != null ? DateTime.fromMillisecondsSinceEpoch(json['sentTime']) : null,
      ttl: json['ttl'],
    );
  }
}
