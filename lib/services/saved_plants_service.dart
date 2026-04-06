import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ayurscan_app/data/models/models.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SavedPlantsService {
  static const String _savedPlantsKey = 'saved_plants';
  static final SavedPlantsService _instance = SavedPlantsService._internal();
  
  factory SavedPlantsService() => _instance;
  SavedPlantsService._internal();

  // Get current user ID for user-specific storage
  String? get _userId => FirebaseAuth.instance.currentUser?.uid;

  // Check if user is authenticated
  bool get isUserAuthenticated => FirebaseAuth.instance.currentUser != null;

  // Save a plant to user's library
  Future<bool> savePlant(Plant plant) async {
    if (!isUserAuthenticated) {
      return false; // User not authenticated
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userKey = '${_userId}_$_savedPlantsKey';
      
      // Get existing saved plants
      final savedPlantsJson = prefs.getStringList(userKey) ?? [];
      final savedPlants = savedPlantsJson
          .map((json) => Plant.fromJson(jsonDecode(json)))
          .toList();

      // Check if plant is already saved
      if (savedPlants.any((p) => p.id == plant.id)) {
        return false; // Plant already saved
      }

      // Add new plant
      savedPlants.add(plant);
      
      // Save back to storage
      final updatedJson = savedPlants
          .map((p) => jsonEncode(p.toJson()))
          .toList();
      
      await prefs.setStringList(userKey, updatedJson);
      return true;
    } catch (e) {
      print('Error saving plant: $e');
      return false;
    }
  }

  // Remove a plant from user's library
  Future<bool> removePlant(String plantId) async {
    if (!isUserAuthenticated) {
      return false;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userKey = '${_userId}_$_savedPlantsKey';
      
      // Get existing saved plants
      final savedPlantsJson = prefs.getStringList(userKey) ?? [];
      final savedPlants = savedPlantsJson
          .map((json) => Plant.fromJson(jsonDecode(json)))
          .toList();

      // Remove plant
      savedPlants.removeWhere((p) => p.id == plantId);
      
      // Save back to storage
      final updatedJson = savedPlants
          .map((p) => jsonEncode(p.toJson()))
          .toList();
      
      await prefs.setStringList(userKey, updatedJson);
      return true;
    } catch (e) {
      print('Error removing plant: $e');
      return false;
    }
  }

  // Get all saved plants for current user
  Future<List<Plant>> getSavedPlants() async {
    if (!isUserAuthenticated) {
      return [];
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userKey = '${_userId}_$_savedPlantsKey';
      
      final savedPlantsJson = prefs.getStringList(userKey) ?? [];
      return savedPlantsJson
          .map((json) => Plant.fromJson(jsonDecode(json)))
          .toList();
    } catch (e) {
      print('Error getting saved plants: $e');
      return [];
    }
  }

  // Check if a plant is saved
  Future<bool> isPlantSaved(String plantId) async {
    if (!isUserAuthenticated) {
      return false;
    }

    try {
      final savedPlants = await getSavedPlants();
      return savedPlants.any((p) => p.id == plantId);
    } catch (e) {
      print('Error checking if plant is saved: $e');
      return false;
    }
  }

  // Get count of saved plants
  Future<int> getSavedPlantsCount() async {
    final savedPlants = await getSavedPlants();
    return savedPlants.length;
  }

  // Clear all saved plants (for testing or user logout)
  Future<void> clearAllSavedPlants() async {
    if (!isUserAuthenticated) {
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userKey = '${_userId}_$_savedPlantsKey';
      await prefs.remove(userKey);
    } catch (e) {
      print('Error clearing saved plants: $e');
    }
  }
}
