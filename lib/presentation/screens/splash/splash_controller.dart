import 'package:flutter/material.dart';

class SplashController extends ChangeNotifier {
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  SplashController() {
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Simulate loading time
    await Future.delayed(const Duration(seconds: 3));
    _isLoading = false;
    notifyListeners();
  }

  void navigateToNextScreen(BuildContext context) {
    // Navigate to the next screen (will be implemented later)
    Navigator.pushReplacementNamed(context, '/signin');
  }
}
