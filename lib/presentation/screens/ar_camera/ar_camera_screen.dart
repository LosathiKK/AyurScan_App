import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../data/providers/theme_provider.dart';
import '../../../services/yolo_services.dart';
import '../../../data/models/models.dart';
import '../plant_detail/plant_detail_screen.dart';
import 'widgets/camera_overlay.dart';
import 'widgets/plant_info_overlay.dart';

class ARCameraScreen extends StatefulWidget {
  const ARCameraScreen({super.key});

  @override
  State<ARCameraScreen> createState() => _ARCameraScreenState();
}

class _ARCameraScreenState extends State<ARCameraScreen>
    with TickerProviderStateMixin {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;
  bool _isScanning = false;
  bool _isModelLoaded = false;
  bool _isProcessing = false;
  
  // Plant detection results
  Plant? _detectedPlant;
  String? _detectedPlantName;
  double? _detectionConfidence;
  
  // AR overlay state
  bool _showAROverlay = false;
  Timer? _overlayTimer;
  Timer? _cooldownTimer;
  bool _isOnCooldown = false;
  
  // Animation controllers
  late AnimationController _scanAnimationController;
  late AnimationController _pulseAnimationController;
  late AnimationController _captureAnimationController;
  late Animation<double> _scanAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<double> _captureAnimation;

  final YoloService _yoloService = YoloService();

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _initializeCamera();
    _loadModel();
  }

  void _initializeAnimations() {
    _scanAnimationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    
    _pulseAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _captureAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scanAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scanAnimationController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseAnimationController,
      curve: Curves.easeInOut,
    ));
    
    _captureAnimation = Tween<double>(
      begin: 1.0,
      end: 0.8,
    ).animate(CurvedAnimation(
      parent: _captureAnimationController,
      curve: Curves.easeInOut,
    ));

    _scanAnimationController.repeat(reverse: true);
    _pulseAnimationController.repeat(reverse: true);
  }

  Future<void> _initializeCamera() async {
    try {
      // Request camera permission
      final status = await Permission.camera.request();
      if (status != PermissionStatus.granted) {
        _showPermissionDeniedDialog();
        return;
      }

      // Get available cameras
      _cameras = await availableCameras();
      if (_cameras == null || _cameras!.isEmpty) {
        _showErrorDialog('No cameras found');
        return;
      }

      // Initialize camera controller
      _cameraController = CameraController(
        _cameras![0],
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();
      
      if (mounted) {
        setState(() {
          _isCameraInitialized = true;
        });
        _startScanning();
      }
    } catch (e) {
      _showErrorDialog('Failed to initialize camera: $e');
    }
  }

  Future<void> _loadModel() async {
    try {
      print("🔄 AR Camera: Loading plant identification model...");
      final success = await _yoloService.loadModel();
      
      if (mounted) {
        setState(() {
          _isModelLoaded = success;
        });
      }
      
      if (success) {
        print("✅ AR Camera: Model loaded successfully");
      } else {
        print("❌ AR Camera: Failed to load model");
        _showErrorDialog('Failed to load AI model. Please restart the app.');
      }
    } catch (e) {
      print("❌ AR Camera: Error loading model: $e");
      if (mounted) {
        setState(() {
          _isModelLoaded = false;
        });
        _showErrorDialog('Error loading AI model: $e');
      }
    }
  }

  void _startScanning() {
    if (_isScanning || !_isModelLoaded) return;
    
    setState(() {
      _isScanning = true;
    });
    print("🔍 AR Camera: Started scanning for plants");
  }

  void _stopScanning() {
    setState(() {
      _isScanning = false;
      _showAROverlay = false;
      _detectedPlant = null;
      _detectedPlantName = null;
      _detectionConfidence = null;
    });
    
    _overlayTimer?.cancel();
    _cooldownTimer?.cancel();
    print("⏹️ AR Camera: Stopped scanning");
  }

  Future<void> _captureAndIdentifyPlant() async {
    if (!_isScanning || !_isModelLoaded || _isProcessing || _isOnCooldown) {
      return;
    }

    try {
      setState(() {
        _isProcessing = true;
      });

      // Trigger capture animation
      _captureAnimationController.forward().then((_) {
        _captureAnimationController.reverse();
      });

      print("📸 AR Camera: Capturing image for plant identification...");

      // Capture image from camera
      final XFile imageFile = await _cameraController!.takePicture();
      final File image = File(imageFile.path);

      // Run plant identification
      final Plant? identifiedPlant = await _yoloService.identifyPlant(image.path);

      if (mounted) {
        setState(() {
          _isProcessing = false;
        });

        if (identifiedPlant != null) {
          // Plant identified successfully
          _showPlantDetection(identifiedPlant);
          print("✅ AR Camera: Plant identified - ${identifiedPlant.name} (${(identifiedPlant.confidence * 100).toStringAsFixed(1)}%)");
        } else {
          // No plant identified
          _showNoPlantFound();
          print("❌ AR Camera: No plant identified in the image");
        }

        // Start cooldown to prevent rapid successive captures
        _startCooldown();
      }
    } catch (e) {
      print("❌ AR Camera: Error during plant identification: $e");
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        _showErrorDialog('Error identifying plant: $e');
        _startCooldown();
      }
    }
  }

  void _showPlantDetection(Plant plant) {
    setState(() {
      _detectedPlant = plant;
      _detectedPlantName = plant.name;
      _detectionConfidence = plant.confidence;
      _showAROverlay = true;
    });

    // Auto-hide overlay after 5 seconds
    _overlayTimer?.cancel();
    _overlayTimer = Timer(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _showAROverlay = false;
          _detectedPlant = null;
          _detectedPlantName = null;
          _detectionConfidence = null;
        });
      }
    });
  }

  void _showNoPlantFound() {
    setState(() {
      _detectedPlantName = "No Plant Found";
      _detectionConfidence = 0.0;
      _showAROverlay = true;
    });

    // Auto-hide overlay after 3 seconds
    _overlayTimer?.cancel();
    _overlayTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showAROverlay = false;
          _detectedPlantName = null;
          _detectionConfidence = null;
        });
      }
    });
  }

  void _startCooldown() {
    setState(() {
      _isOnCooldown = true;
    });

    _cooldownTimer?.cancel();
    _cooldownTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isOnCooldown = false;
        });
      }
    });
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Camera Permission Required'),
        content: const Text(
          'This app needs camera access to identify plants. Please enable camera permission in settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: const Text('Settings'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _onPlantDetected() {
    if (_detectedPlant != null) {
      // Navigate to plant detail screen with real plant data
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PlantDetailScreen(plant: _detectedPlant!),
        ),
      );
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _scanAnimationController.dispose();
    _pulseAnimationController.dispose();
    _captureAnimationController.dispose();
    _overlayTimer?.cancel();
    _cooldownTimer?.cancel();
    _yoloService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        if (!_isCameraInitialized || _cameraController == null) {
          return Scaffold(
            backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
              ),
              const SizedBox(height: 16),
              Text(
                _isModelLoaded ? 'Initializing Camera...' : 'Loading AI Model...',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              if (!_isModelLoaded) ...[
                const SizedBox(height: 8),
                const Text(
                  'This may take a few moments...',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
              const SizedBox(height: 32),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Camera preview
            Positioned.fill(
              child: CameraPreview(_cameraController!),
            ),
            
            // Camera overlay with scanning animation
            Positioned.fill(
              child: CameraOverlay(
                isScanning: _isScanning,
                scanAnimation: _scanAnimation,
                pulseAnimation: _pulseAnimation,
              ),
            ),
            
            // Plant detection overlay
            if (_showAROverlay && _detectedPlantName != null)
              Positioned.fill(
                child: PlantInfoOverlay(
                  plantName: _detectedPlantName!,
                  confidence: _detectionConfidence ?? 0.0,
                  onTap: _detectedPlant != null ? _onPlantDetected : () {},
                ),
              ),
            
            // Top controls
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  
                  // Scan status
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _isScanning 
                          ? (_isProcessing ? Colors.blue : Colors.green)
                          : (_isOnCooldown ? Colors.orange : Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _isProcessing 
                          ? 'Processing...'
                          : _isOnCooldown
                              ? 'Cooldown...'
                              : _isScanning 
                                  ? 'Ready to Scan' 
                                  : 'Ready',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Bottom controls
            Positioned(
              bottom: 32,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Gallery button
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      // Navigate to image upload screen
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.photo_library,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                  
                  // Stop scanning button (only show when scanning)
                  if (_isScanning)
                    GestureDetector(
                      onTap: _stopScanning,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Icon(
                          Icons.stop,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  
                  // Capture/Scan toggle button
                  GestureDetector(
                    onTap: () {
                      if (_isScanning) {
                        if (_isProcessing || _isOnCooldown) {
                          // Show feedback that capture is not available
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(_isProcessing 
                                  ? 'Processing previous image...' 
                                  : 'Please wait for cooldown to finish'),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        } else {
                          // Capture and identify plant
                          _captureAndIdentifyPlant();
                        }
                      } else {
                        // Start scanning
                        _startScanning();
                      }
                    },
                    child: AnimatedBuilder(
                      animation: _captureAnimation,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _captureAnimation.value,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: _isScanning 
                                  ? (_isProcessing || _isOnCooldown ? Colors.grey : Colors.white)
                                  : Colors.green,
                              borderRadius: BorderRadius.circular(35),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Icon(
                              _isScanning 
                                  ? (_isProcessing ? Icons.hourglass_empty : Icons.camera_alt)
                                  : Icons.play_arrow,
                              color: _isScanning 
                                  ? (_isProcessing || _isOnCooldown ? Colors.white70 : Colors.black)
                                  : Colors.white,
                              size: 32,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  
                  // Flash button
                  GestureDetector(
                    onTap: () {
                      // Toggle flash
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.flash_on,
                        color: Colors.white,
                        size: 28,
                      ),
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
}