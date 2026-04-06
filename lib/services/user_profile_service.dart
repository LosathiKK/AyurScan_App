import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/models/user_profile.dart';
import 'imagebb_service.dart';

class UserProfileService {
  static const String _collection = 'userProfiles';
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user's profile
  Future<UserProfile?> getCurrentUserProfile() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final doc = await _firestore
          .collection(_collection)
          .doc(user.uid)
          .get();

      if (doc.exists) {
        return UserProfile.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      print('Error getting user profile: $e');
      return null;
    }
  }

  // Create or update user profile
  Future<bool> saveUserProfile(UserProfile profile) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Check if profile exists
      final doc = await _firestore
          .collection(_collection)
          .doc(user.uid)
          .get();

      if (doc.exists) {
        // Update existing profile
        await _firestore
            .collection(_collection)
            .doc(user.uid)
            .update(profile.toMap());
      } else {
        // Create new profile
        await _firestore
            .collection(_collection)
            .doc(user.uid)
            .set(profile.toMap());
      }

      // Update Firebase Auth display name
      await user.updateDisplayName(profile.displayName);

      return true;
    } catch (e) {
      print('Error saving user profile: $e');
      return false;
    }
  }

  // Update specific fields
  Future<bool> updateUserProfile({
    String? displayName,
    String? phone,
    String? bio,
    String? role,
    String? profileImageUrl,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      final updateData = <String, dynamic>{
        'updatedAt': DateTime.now().toIso8601String(),
      };

      if (displayName != null) updateData['displayName'] = displayName;
      if (phone != null) updateData['phone'] = phone;
      if (bio != null) updateData['bio'] = bio;
      if (role != null) updateData['role'] = role;
      if (profileImageUrl != null) updateData['profileImageUrl'] = profileImageUrl;

      // Check if document exists first
      final docRef = _firestore.collection(_collection).doc(user.uid);
      final doc = await docRef.get();

      if (doc.exists) {
        // Document exists, update it
        await docRef.update(updateData);
        print('✅ Profile updated successfully');
      } else {
        // Document doesn't exist, create it
        final now = DateTime.now();
        final profileData = {
          'uid': user.uid,
          'displayName': displayName ?? user.displayName ?? '',
          'email': user.email ?? '',
          'phone': phone,
          'bio': bio,
          'role': role ?? 'Ayurvedic Student',
          'profileImageUrl': profileImageUrl,
          'createdAt': now.toIso8601String(),
          'updatedAt': now.toIso8601String(),
        };
        
        await docRef.set(profileData);
        print('✅ Profile created successfully');
      }

      // Update Firebase Auth display name if provided
      if (displayName != null) {
        await user.updateDisplayName(displayName);
      }

      return true;
    } catch (e) {
      print('Error updating user profile: $e');
      return false;
    }
  }

  // Create initial profile for new user
  Future<bool> createInitialProfile({
    required String displayName,
    required String email,
    String? phone,
    String? bio,
    String? role,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      final now = DateTime.now();
      final profile = UserProfile(
        uid: user.uid,
        displayName: displayName,
        email: email,
        phone: phone,
        bio: bio,
        role: role ?? 'Ayurvedic Student',
        createdAt: now,
        updatedAt: now,
      );

      await _firestore
          .collection(_collection)
          .doc(user.uid)
          .set(profile.toMap());

      // Update Firebase Auth display name
      await user.updateDisplayName(displayName);

      return true;
    } catch (e) {
      print('Error creating initial profile: $e');
      return false;
    }
  }

  // Delete user profile
  Future<bool> deleteUserProfile() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      await _firestore
          .collection(_collection)
          .doc(user.uid)
          .delete();

      return true;
    } catch (e) {
      print('Error deleting user profile: $e');
      return false;
    }
  }

  // Stream user profile for real-time updates
  Stream<UserProfile?> getUserProfileStream() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value(null);

    return _firestore
        .collection(_collection)
        .doc(user.uid)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return UserProfile.fromMap(doc.data()!);
      }
      return null;
    });
  }

  // Update profile image using ImageBB
  Future<bool> updateProfileImage(String imageUrl) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      await _firestore
          .collection(_collection)
          .doc(user.uid)
          .update({
        'profileImageUrl': imageUrl,
        'updatedAt': DateTime.now().toIso8601String(),
      });

      print('✅ Profile image updated successfully');
      return true;
    } catch (e) {
      print('❌ Error updating profile image: $e');
      return false;
    }
  }

  // Upload and update profile image
  Future<bool> uploadAndUpdateProfileImage(String imagePath) async {
    try {
      // Upload image to ImageBB
      final imageUrl = await ImageBBService.uploadImageFromFile(File(imagePath));
      
      if (imageUrl != null) {
        // Update profile with new image URL
        return await updateProfileImage(imageUrl);
      }
      
      return false;
    } catch (e) {
      print('❌ Error uploading and updating profile image: $e');
      return false;
    }
  }
}
