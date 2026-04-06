import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';
import '../data/models/plant_model.dart';
import 'plant_database_service.dart';

class YoloService {
  static final YoloService _instance = YoloService._internal();
  factory YoloService() => _instance;
  YoloService._internal();

  Interpreter? _interpreter;
  bool _isModelLoaded = false;
  
  // Model configuration for MobileNetV2
  static const int inputSize = 224; // MobileNetV2 standard input size
  static const int numClasses = 6; // Updated to match label.txt
  static const List<String> classNames = [
    'Arjun Leaf',
    'Curry leaf',
    'Marsh Pennywort Leaf',
    'Mint Leaf',
    'Neem Leaf',
    'Rubble Leaf'
  ];

  Future<bool> loadModel() async {
    try {
      print("🔄 Loading TensorFlow Lite model...");
      
      // Load the new MobileNetV2 model
      _interpreter = await Interpreter.fromAsset('assets/models/medicinal_plants_model.tflite');
      _isModelLoaded = true;
      
      print("✅ Model loaded successfully");
      print("📊 Input shape: ${_interpreter!.getInputTensors()[0].shape}");
      print("📊 Output shape: ${_interpreter!.getOutputTensors()[0].shape}");
      
      // Test the model
      await testModelOutput();
      
      return true;
    } catch (e) {
      print("❌ Error loading model: $e");
      _isModelLoaded = false;
      return false;
    }
  }

  Future<void> testModelOutput() async {
    try {
      print("🧪 Testing model output structure...");
      
      // Create a dummy input with 4D structure
      final input = List.generate(
        1, // batch size
        (batch) => List.generate(
          inputSize,
          (i) => List.generate(
            inputSize,
            (j) => List.generate(3, (k) => 0.0),
          ),
        ),
      );

      // Get output tensor shape
      final outputTensors = _interpreter!.getOutputTensors();
      final outputShape = outputTensors[0].shape;
      print("📊 Model output shape: $outputShape");

      // Prepare output tensor
      dynamic output;
      if (outputShape.length == 2) {
        output = List.generate(
          outputShape[0],
          (batch) => List.generate(
            outputShape[1],
            (classIndex) => 0.0,
          ),
        );
      } else if (outputShape.length == 3) {
        output = List.generate(
          outputShape[0],
          (batch) => List.generate(
            outputShape[1],
            (detection) => List.generate(
              outputShape[2],
              (classIndex) => 0.0,
            ),
          ),
        );
      } else {
        output = List.generate(
          outputShape[0],
          (batch) => List.generate(
            outputShape[1],
            (detection) => List.generate(
              outputShape[2],
              (attribute) => 0.0,
            ),
          ),
        );
      }

      // Run inference
      _interpreter!.run(input, output);
      print("✅ Test inference completed");
      
      // Test postprocessing
      final result = _postprocessOutput(output);
      if (result != null) {
        print("✅ Postprocessing test successful");
      } else {
        print("❌ Postprocessing test failed");
      }
    } catch (e) {
      print("❌ Model test failed: $e");
    }
  }

  Future<Plant?> identifyPlant(String imagePath) async {
    if (!_isModelLoaded) {
      print("❌ Model not loaded");
      return null;
    }

    try {
      print("🔍 Identifying plant from image: $imagePath");
      
      // Load and preprocess image
      final imageBytes = await File(imagePath).readAsBytes();
      return await identifyPlantFromBytes(imageBytes);
    } catch (e) {
      print("❌ Error identifying plant: $e");
      return null;
    }
  }

  Future<Plant?> identifyPlantFromBytes(Uint8List imageBytes) async {
    if (!_isModelLoaded) {
      print("❌ Model not loaded");
      return null;
    }

    try {
      print("🔍 Identifying plant from bytes...");
      print("📊 Model configuration:");
      print("   - Input size: $inputSize x $inputSize");
      print("   - Number of classes: $numClasses");
      print("   - Class names: $classNames");
      
      // Decode image
      print("🔄 Step 1: Decoding image...");
      final image = img.decodeImage(imageBytes);
      if (image == null) {
        print("❌ Failed to decode image");
        return null;
      }
      print("✅ Image decoded successfully: ${image.width}x${image.height}");

      // Basic image validation
      if (image.width < 50 || image.height < 50) {
        print("❌ Image too small: ${image.width}x${image.height} (minimum 50x50)");
        return null;
      }

      // Check if image is too dark (might indicate poor quality)
      final avgBrightness = _calculateAverageBrightness(image);
      if (avgBrightness < 30) {
        print("⚠️ Image appears very dark (brightness: ${avgBrightness.toStringAsFixed(1)}) - might affect accuracy");
      } else if (avgBrightness > 220) {
        print("⚠️ Image appears very bright (brightness: ${avgBrightness.toStringAsFixed(1)}) - might affect accuracy");
      }

      // Preprocess image
      print("🔄 Step 2: Preprocessing image...");
      final input = _preprocessImage(image);
      if (input == null) {
        print("❌ Failed to preprocess image");
        return null;
      }
      print("✅ Image preprocessed successfully");

      // Run inference
      print("🔄 Step 3: Running inference...");
      final output = await _runInference(input);
      if (output == null) {
        print("❌ Failed to run inference");
        return null;
      }
      print("✅ Inference completed successfully");

      // Postprocess output
      print("🔄 Step 4: Postprocessing output...");
      final result = _postprocessOutput(output);
      if (result == null) {
        print("❌ Failed to postprocess output - no plant identified");
        return null;
      }

      // Get plant details
      final plantName = result['className'] as String;
      final confidence = result['confidence'] as double;
      
      print("✅ Plant identified: $plantName (${(confidence * 100).toStringAsFixed(1)}%)");
      
      // Get plant model from database
      print("🔄 Step 5: Getting plant details from database...");
      final plant = PlantDatabaseService.getPlantModel(plantName, confidence);
      if (plant != null) {
        print("✅ Plant details retrieved successfully");
        print("   - Name: ${plant.name}");
        print("   - Scientific name: ${plant.scientificName}");
        print("   - Confidence: ${(plant.confidence * 100).toStringAsFixed(1)}%");
      } else {
        print("❌ Failed to get plant details from database");
      }
      
      return plant;
    } catch (e) {
      print("❌ Error identifying plant: $e");
      return null;
    }
  }

  // Calculate average brightness of an image
  double _calculateAverageBrightness(img.Image image) {
    int totalBrightness = 0;
    int pixelCount = 0;
    
    for (int y = 0; y < image.height; y += 10) { // Sample every 10th pixel for performance
      for (int x = 0; x < image.width; x += 10) {
        final pixel = image.getPixel(x, y);
        final r = pixel.r.toInt();
        final g = pixel.g.toInt();
        final b = pixel.b.toInt();
        
        // Calculate brightness using luminance formula
        final brightness = (0.299 * r + 0.587 * g + 0.114 * b);
        totalBrightness += brightness.toInt();
        pixelCount++;
      }
    }
    
    return pixelCount > 0 ? totalBrightness / pixelCount : 0;
  }

  List<List<List<List<double>>>>? _preprocessImage(img.Image image) {
    try {
      print("🔄 Preprocessing image...");
      
      // Resize image to input size
      final resizedImage = img.copyResize(
        image,
        width: inputSize,
        height: inputSize,
        interpolation: img.Interpolation.linear,
      );
      
      print("📊 Resized image: ${resizedImage.width}x${resizedImage.height}");
      
      // Convert to RGB and normalize - Add batch dimension for 4D tensor
      final input = List.generate(
        1, // batch size
        (batch) => List.generate(
          inputSize,
          (i) => List.generate(
            inputSize,
            (j) => List.generate(3, (k) => 0.0),
          ),
        ),
      );
      
      for (int i = 0; i < inputSize; i++) {
        for (int j = 0; j < inputSize; j++) {
          final pixel = resizedImage.getPixel(j, i);
          // MobileNetV2 expects normalized values between -1 and 1
          input[0][i][j][0] = (pixel.r.toDouble() / 255.0) * 2.0 - 1.0;   // Red channel
          input[0][i][j][1] = (pixel.g.toDouble() / 255.0) * 2.0 - 1.0;   // Green channel
          input[0][i][j][2] = (pixel.b.toDouble() / 255.0) * 2.0 - 1.0;   // Blue channel
        }
      }
      
      print("✅ Image preprocessed successfully");
      return input;
    } catch (e) {
      print("❌ Error preprocessing image: $e");
      return null;
    }
  }

  Future<dynamic> _runInference(List<List<List<List<double>>>> input) async {
    try {
      if (_interpreter == null) {
        throw Exception('Interpreter not initialized');
      }
      
      // Get output tensor shape from the model
      final outputTensors = _interpreter!.getOutputTensors();
      if (outputTensors.isEmpty) {
        throw Exception('No output tensors found in model');
      }
      
      final outputShape = outputTensors[0].shape;
      print("📊 Output tensor shape: $outputShape");
      
      // Prepare output tensor based on model's actual output shape
      dynamic output;
      
      if (outputShape.length == 2) {
        // Shape: [1, 6] - direct class probabilities
        output = List.generate(
          outputShape[0], // batch size
          (batch) => List.generate(
            outputShape[1], // number of classes
            (classIndex) => 0.0, // single value per class (not wrapped in array)
          ),
        );
      } else if (outputShape.length == 3) {
        // Shape: [1, 1, 6] - single detection with 6 classes
        output = List.generate(
          outputShape[0], // batch size
          (batch) => List.generate(
            outputShape[1], // number of detections
            (detection) => List.generate(
              outputShape[2], // number of classes
              (classIndex) => 0.0,
            ),
          ),
        );
      } else {
        // Default: assume 3D structure
        output = List.generate(
          outputShape[0], // batch size
          (batch) => List.generate(
            outputShape[1], // number of detections
            (detection) => List.generate(
              outputShape[2], // number of attributes per detection
              (attribute) => 0.0,
            ),
          ),
        );
      }

      print("🔄 Running inference...");
      // Run inference
      _interpreter!.run(input, output);
      print("✅ Inference completed");

      // Wrap the output in an additional dimension to match expected return type
      return [output];
    } catch (e) {
      print("❌ Error during inference: $e");
      rethrow;
    }
  }

  // Postprocess model output to get plant classification
  Map<String, dynamic>? _postprocessOutput(
    dynamic output,
  ) {
    try {
      print("🔍 Starting postprocessing for MobileNetV2...");
      print("📊 Output type: ${output.runtimeType}");
      
      List<double> classProbabilities = [];
      
      // MobileNetV2 typically outputs a 1D array of probabilities
      // Try direct access first (most common for MobileNetV2)
      if (output is List && output.length > 0) {
        if (output[0] is List && output[0].length >= numClasses) {
          // 2D structure: [[prob1, prob2, ..., prob6]]
          for (int i = 0; i < numClasses; i++) {
            if (output[0][i] is double) {
              classProbabilities.add(output[0][i]);
            }
          }
          print("📊 Direct 2D access found ${classProbabilities.length} values");
        } else if (output.length >= numClasses) {
          // 1D structure: [prob1, prob2, ..., prob6]
          for (int i = 0; i < numClasses; i++) {
            if (output[i] is double) {
              classProbabilities.add(output[i]);
            }
          }
          print("📊 Direct 1D access found ${classProbabilities.length} values");
        }
      }
      
      // Fallback: recursive extraction
      if (classProbabilities.length < numClasses) {
        print("🔄 Using fallback recursive extraction...");
        classProbabilities = [];
        
        void extractDoubles(dynamic item) {
          if (item is List) {
            for (var subItem in item) {
              extractDoubles(subItem);
            }
          } else if (item is double) {
            classProbabilities.add(item);
          }
        }
        
        extractDoubles(output);
        print("📊 Recursive extraction found ${classProbabilities.length} values");
      }
      
      if (classProbabilities.length < numClasses) {
        print("❌ Not enough values found: ${classProbabilities.length} (expected $numClasses)");
        return null;
      }
      
      // Take the first 6 values as class probabilities
      classProbabilities = classProbabilities.take(numClasses).toList();
      print("📊 Final class probabilities: $classProbabilities");
      
      // Print all class probabilities with names
      for (int i = 0; i < classProbabilities.length; i++) {
        print("📊 ${classNames[i]}: ${(classProbabilities[i] * 100).toStringAsFixed(1)}%");
      }
      
      // Find the class with highest probability
      int maxIndex = 0;
      double maxProbability = classProbabilities[0];
      
      for (int i = 1; i < classProbabilities.length; i++) {
        if (classProbabilities[i] > maxProbability) {
          maxProbability = classProbabilities[i];
          maxIndex = i;
        }
      }
      
      // Check if the model is too confident (might indicate overfitting or bias)
      if (maxProbability > 0.95) {
        print("⚠️ Very high confidence (${(maxProbability * 100).toStringAsFixed(1)}%) - possible overfitting");
      }
      
      // Implement confidence thresholding to improve accuracy
      // Increased threshold to reduce false positives with non-plant images
      const double confidenceThreshold = 0.85; // 85% confidence threshold
      
      if (maxProbability < confidenceThreshold) {
        print("❌ Confidence too low: ${(maxProbability * 100).toStringAsFixed(1)}% (threshold: ${(confidenceThreshold * 100).toStringAsFixed(0)}%)");
        print("💡 Consider this as 'unidentified' - model is not confident enough");
        return null;
      }
      
      // Check for model bias - if one class is always winning
      final secondHighest = classProbabilities.where((p) => p != maxProbability).reduce((a, b) => a > b ? a : b);
      final confidenceGap = maxProbability - secondHighest;
      if (confidenceGap > 0.8) {
        print("⚠️ Large confidence gap (${(confidenceGap * 100).toStringAsFixed(1)}%) - possible model bias");
      }
      
      // Additional validation for non-plant detection
      // Check if the confidence distribution suggests a non-plant image
      final avgConfidence = classProbabilities.reduce((a, b) => a + b) / classProbabilities.length;
      final maxConfidence = maxProbability;
      final confidenceSpread = maxConfidence - avgConfidence;
      
      // If confidence is too evenly distributed, it might be a non-plant image
      if (confidenceSpread < 0.3 && maxConfidence < 0.9) {
        print("⚠️ Low confidence spread (${(confidenceSpread * 100).toStringAsFixed(1)}%) - possible non-plant image");
        print("💡 Model is not confident enough to distinguish between classes");
        return null;
      }
      
      // Additional check: if the highest confidence is still relatively low
      // and there are multiple classes with similar probabilities
      final topThree = classProbabilities.toList()
        ..sort((a, b) => b.compareTo(a));
      final topThreeSum = topThree.take(3).reduce((a, b) => a + b);
      
      if (topThreeSum < 0.95 && maxConfidence < 0.9) {
        print("⚠️ Top 3 classes sum to ${(topThreeSum * 100).toStringAsFixed(1)}% - possible ambiguous image");
        print("💡 Model is uncertain between multiple classes");
        return null;
      }
      
      final className = classNames[maxIndex];
      final confidence = maxProbability;
      
      print("✅ Identified: $className (${(confidence * 100).toStringAsFixed(1)}%)");
      
      // Show top 3 predictions for better debugging
      print("🔍 Top 3 predictions:");
      final sortedIndices = List.generate(classProbabilities.length, (i) => i)
          ..sort((a, b) => classProbabilities[b].compareTo(classProbabilities[a]));
      
      for (int i = 0; i < 3 && i < sortedIndices.length; i++) {
        final idx = sortedIndices[i];
        print("   ${i + 1}. ${classNames[idx]}: ${(classProbabilities[idx] * 100).toStringAsFixed(1)}%");
      }
      
      return {
        'className': className,
        'confidence': confidence,
        'classProbabilities': classProbabilities,
        'topPredictions': sortedIndices.take(3).map((i) => {
          'name': classNames[i],
          'confidence': classProbabilities[i]
        }).toList(),
      };
    } catch (e) {
      print("❌ Error in postprocessing: $e");
      return null;
    }
  }


  // Diagnostic method to check model and test with dummy data
  Future<void> runDiagnostics() async {
    try {
      print("🔧 Running diagnostics...");
      
      if (!_isModelLoaded) {
        print("❌ Model not loaded");
        return;
      }
      
      // Check model details
      final inputTensors = _interpreter!.getInputTensors();
      final outputTensors = _interpreter!.getOutputTensors();
      
      print("📊 Model Details:");
      print("   - Input tensors: ${inputTensors.length}");
      print("   - Output tensors: ${outputTensors.length}");
      
      if (inputTensors.isNotEmpty) {
        print("   - Input shape: ${inputTensors[0].shape}");
        print("   - Input type: ${inputTensors[0].type}");
      }
      
      if (outputTensors.isNotEmpty) {
        print("   - Output shape: ${outputTensors[0].shape}");
        print("   - Output type: ${outputTensors[0].type}");
      }
      
      // Test with dummy data
      print("🧪 Testing with dummy data...");
      final dummyInput = List.generate(
        1, // batch size
        (batch) => List.generate(
          inputSize,
          (i) => List.generate(
            inputSize,
            (j) => List.generate(3, (k) => 0.5), // Use 0.5 instead of 0.0
          ),
        ),
      );
      
      final output = await _runInference(dummyInput);
      if (output != null) {
        print("✅ Dummy inference successful");
        final result = _postprocessOutput(output);
        if (result != null) {
          print("✅ Dummy postprocessing successful");
          print("   - Result: ${result['className']} (${(result['confidence'] * 100).toStringAsFixed(1)}%)");
        } else {
          print("❌ Dummy postprocessing failed");
        }
      } else {
        print("❌ Dummy inference failed");
      }
      
    } catch (e) {
      print("❌ Diagnostics failed: $e");
    }
  }

  // Method to analyze model behavior and suggest improvements
  void analyzeModelBehavior() {
    print("🔬 Model Behavior Analysis:");
    print("📊 Current Issues Identified:");
    print("   1. Model shows bias towards 'Curry leaf' predictions");
    print("   2. High confidence scores (>95%) may indicate overfitting");
    print("   3. Some plants not being identified correctly");
    print("");
    print("🔧 Potential Solutions:");
    print("   1. Check training data balance - ensure equal samples per class");
    print("   2. Verify image preprocessing matches training data");
    print("   3. Consider data augmentation during training");
    print("   4. Check for class imbalance in training dataset");
    print("   5. Verify model architecture is appropriate for the task");
    print("");
    print("📈 Recommended Actions:");
    print("   - Retrain with balanced dataset (equal images per class)");
    print("   - Use data augmentation (rotation, brightness, contrast)");
    print("   - Add validation set to monitor overfitting");
    print("   - Consider using a different model architecture");
    print("   - Implement confidence thresholding (e.g., reject if <70%)");
  }

  void dispose() {
    _interpreter?.close();
    _interpreter = null;
    _isModelLoaded = false;
  }
}
