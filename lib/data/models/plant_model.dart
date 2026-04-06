class Plant {
  final String id;
  final String name;
  final String scientificName;
  final String commonName;
  final String description;
  final String medicinalUses;
  final String cultivationTips;
  final String imageUrl;
  final double confidence;
  final List<String> categories;
  final Map<String, dynamic> properties;

  Plant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.commonName,
    required this.description,
    required this.medicinalUses,
    required this.cultivationTips,
    required this.imageUrl,
    required this.confidence,
    required this.categories,
    required this.properties,
  });

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      scientificName: json['scientific_name'] ?? '',
      commonName: json['common_name'] ?? '',
      description: json['description'] ?? '',
      medicinalUses: json['medicinal_uses'] ?? '',
      cultivationTips: json['cultivation_tips'] ?? '',
      imageUrl: json['image_url'] ?? '',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      categories: List<String>.from(json['categories'] ?? []),
      properties: Map<String, dynamic>.from(json['properties'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'scientific_name': scientificName,
      'common_name': commonName,
      'description': description,
      'medicinal_uses': medicinalUses,
      'cultivation_tips': cultivationTips,
      'image_url': imageUrl,
      'confidence': confidence,
      'categories': categories,
      'properties': properties,
    };
  }

  // Create a plant from YOLO detection result
  factory Plant.fromDetection({
    required String detectedClass,
    required double confidence,
    required Map<String, dynamic> classData,
  }) {
    return Plant(
      id: detectedClass,
      name: classData['name'] ?? detectedClass,
      scientificName: classData['scientific_name'] ?? '',
      commonName: classData['common_name'] ?? detectedClass,
      description: classData['description'] ?? 'No description available',
      medicinalUses: classData['medicinal_uses'] ?? 'No medicinal uses documented',
      cultivationTips: classData['cultivation_tips'] ?? 'No cultivation tips available',
      imageUrl: classData['image_url'] ?? 'assets/images/placeholders/plant_placeholder.png',
      confidence: confidence,
      categories: List<String>.from(classData['categories'] ?? []),
      properties: Map<String, dynamic>.from(classData['properties'] ?? {}),
    );
  }

  // Get display name (prefer common name, fallback to scientific name)
  String get displayName {
    if (commonName.isNotEmpty) return commonName;
    if (scientificName.isNotEmpty) return scientificName;
    return name;
  }

  // Get confidence percentage
  String get confidencePercentage {
    return '${(confidence * 100).toStringAsFixed(1)}%';
  }

  // Check if plant is identified with high confidence
  bool get isHighConfidence {
    return confidence >= 0.7;
  }

  // Check if plant is identified with medium confidence
  bool get isMediumConfidence {
    return confidence >= 0.5 && confidence < 0.7;
  }

  // Check if plant is identified with low confidence
  bool get isLowConfidence {
    return confidence < 0.5;
  }
}
