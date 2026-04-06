import '../data/models/models.dart';

class PlantDatabaseService {
  // Plant database for the 6 trained plants (updated to match label.txt)
  static final Map<String, Map<String, dynamic>> _plantDatabase = {
    'Arjun Leaf': {
      'name': 'Arjun Leaf',
      'scientific_name': 'Terminalia arjuna',
      'common_name': 'Arjun Tree, Arjuna',
      'description': 'Arjun is a large deciduous tree native to India. The leaves and bark have been used in Ayurvedic medicine for centuries, particularly for heart health. The tree is considered sacred and is often found near temples and water bodies.',
      'medicinal_uses': '• Heart health and cardiovascular support\n• Blood pressure regulation\n• Cholesterol management\n• Anti-inflammatory properties\n• Antioxidant protection\n• Liver health support\n• Wound healing\n• Respiratory health',
      'cultivation_tips': '• Plant in well-draining soil with good organic matter\n• Requires full sun to partial shade\n• Water regularly during dry periods\n• Ideal temperature: 20-35°C (68-95°F)\n• Prune to maintain shape and health\n• Harvest leaves when mature and green\n• Protect young plants from frost',
      'image_url': 'assets/images/plants/arjun.jpg',
      'categories': ['Medicinal', 'Heart Health', 'Ayurvedic', 'Cardiovascular', 'Anti-inflammatory'],
      'properties': {
        'type': 'Deciduous Tree',
        'origin': 'Indian Subcontinent',
        'climate': 'Tropical/Subtropical',
        'height': '20-30 meters',
        'lifespan': 'Perennial',
        'active_compounds': 'Arjunolic acid, Tannins, Flavonoids, Saponins',
        'harvest_time': 'Year-round',
      },
    },
    'Marsh Pennywort Leaf': {
      'name': 'Marsh Pennywort Leaf',
      'scientific_name': 'Centella asiatica',
      'common_name': 'Gotu Kola, Indian Pennywort, Brahmi',
      'description': 'A small, creeping herbaceous plant found in wetlands and marshy areas. Known as "Brahmi" in Ayurveda, it is considered a powerful brain tonic and has been used for centuries to enhance memory and cognitive function. The leaves are small, kidney-shaped, and grow in clusters.',
      'medicinal_uses': '• Memory enhancement and cognitive function\n• Anxiety and stress reduction\n• Wound healing and skin health\n• Anti-inflammatory properties\n• Blood circulation improvement\n• Antioxidant protection\n• Sleep quality improvement\n• Hair growth stimulation',
      'cultivation_tips': '• Plant in moist, well-draining soil\n• Requires partial shade to full sun\n• Keep soil consistently moist\n• Ideal temperature: 20-30°C (68-86°F)\n• Propagate by division or cuttings\n• Harvest leaves when mature\n• Can be grown in containers or water gardens',
      'image_url': 'assets/images/plants/marsh_pennywort.jpg',
      'categories': ['Medicinal', 'Brain Health', 'Ayurvedic', 'Memory', 'Anti-inflammatory'],
      'properties': {
        'type': 'Herbaceous Perennial',
        'origin': 'Asia, Africa, Australia',
        'climate': 'Tropical/Subtropical',
        'height': '5-15 cm',
        'lifespan': 'Perennial',
        'active_compounds': 'Asiaticoside, Madecassoside, Asiatic acid, Madecassic acid',
        'harvest_time': 'Year-round',
      },
    },
    'Mint Leaf': {
      'name': 'Mint Leaf',
      'scientific_name': 'Mentha spicata',
      'common_name': 'Spearmint, Garden Mint, Pudina',
      'description': 'A fast-growing, aromatic herb with bright green, serrated leaves. Mint is one of the most popular culinary herbs worldwide and has been used for both culinary and medicinal purposes for thousands of years. It has a refreshing, cooling taste and aroma.',
      'medicinal_uses': '• Digestive health and stomach relief\n• Respiratory health and congestion relief\n• Anti-inflammatory properties\n• Antioxidant protection\n• Headache and migraine relief\n• Oral health and fresh breath\n• Stress and anxiety reduction\n• Skin health and cooling effect',
      'cultivation_tips': '• Plant in moist, well-draining soil\n• Requires partial shade to full sun\n• Keep soil consistently moist\n• Ideal temperature: 15-25°C (59-77°F)\n• Harvest leaves regularly to encourage growth\n• Can be grown in containers or garden beds\n• Propagate by division or cuttings',
      'image_url': 'assets/images/plants/mint.jpg',
      'categories': ['Culinary', 'Medicinal', 'Digestive Health', 'Respiratory', 'Anti-inflammatory'],
      'properties': {
        'type': 'Herbaceous Perennial',
        'origin': 'Europe, Asia',
        'climate': 'Temperate/Subtropical',
        'height': '30-90 cm',
        'lifespan': 'Perennial',
        'active_compounds': 'Menthol, Menthone, Carvone, Limonene',
        'harvest_time': 'Year-round',
      },
    },
    'Rubble Leaf': {
      'name': 'Rubble Leaf',
      'scientific_name': 'Plectranthus amboinicus',
      'common_name': 'Cuban Oregano, Mexican Mint, Indian Borage',
      'description': 'A succulent herb with thick, fleshy leaves that have a strong, aromatic flavor. Often confused with oregano, it is widely used in Caribbean, Latin American, and Indian cuisines. The leaves are thick, hairy, and have a distinctive mint-oregano flavor.',
      'medicinal_uses': '• Respiratory health and cough relief\n• Digestive health and stomach disorders\n• Anti-inflammatory properties\n• Antioxidant protection\n• Skin health and wound healing\n• Fever reduction\n• Headache relief\n• Immune system support',
      'cultivation_tips': '• Plant in well-draining soil\n• Requires bright, indirect sunlight\n• Water when soil feels dry\n• Ideal temperature: 20-30°C (68-86°F)\n• Propagate by stem cuttings\n• Harvest leaves as needed\n• Can be grown indoors or outdoors',
      'image_url': 'assets/images/plants/rubble_leaf.jpg',
      'categories': ['Culinary', 'Medicinal', 'Respiratory', 'Digestive Health', 'Anti-inflammatory'],
      'properties': {
        'type': 'Succulent Herb',
        'origin': 'Tropical Africa, Asia',
        'climate': 'Tropical/Subtropical',
        'height': '30-60 cm',
        'lifespan': 'Perennial',
        'active_compounds': 'Carvacrol, Thymol, Eugenol, Rosmarinic acid',
        'harvest_time': 'Year-round',
      },
    },
    'Curry leaf': {
      'name': 'Curry leaf',
      'scientific_name': 'Murraya koenigii',
      'common_name': 'Curry Tree, Sweet Neem, Kadi Patta',
      'description': 'A tropical to sub-tropical tree native to India and Sri Lanka. The leaves are highly aromatic and are used extensively in South Indian and Sri Lankan cuisine. They have a unique flavor that is essential in curry preparations and are rich in antioxidants and medicinal compounds.',
      'medicinal_uses': '• Diabetes management and blood sugar control\n• Digestive health and stomach disorders\n• Hair growth and scalp health\n• Anti-inflammatory properties\n• Liver protection and detoxification\n• Antioxidant protection\n• Anemia prevention\n• Eye health improvement',
      'cultivation_tips': '• Plant in well-draining, fertile soil\n• Requires full sun to partial shade\n• Keep soil consistently moist but not waterlogged\n• Ideal temperature: 20-30°C (68-86°F)\n• Prune regularly to encourage bushier growth\n• Harvest leaves as needed throughout the year\n• Protect from strong winds',
      'image_url': 'assets/images/plants/curry_leaf.jpg',
      'categories': ['Medicinal', 'Culinary', 'Ayurvedic', 'Anti-diabetic', 'Digestive Health', 'Hair Care'],
      'properties': {
        'type': 'Small Tree/Shrub',
        'origin': 'Indian Subcontinent',
        'climate': 'Tropical/Subtropical',
        'height': '2-6 meters',
        'lifespan': 'Perennial',
        'active_compounds': 'Carbazole alkaloids, Mahanimbine, Murrayanine',
        'harvest_time': 'Year-round',
      },
    },
    'Ginger': {
      'name': 'Ginger',
      'scientific_name': 'Zingiber officinale',
      'common_name': 'Ginger Root, Adrak, Inji, Shunti',
      'description': 'A flowering plant whose rhizome (underground stem) is widely used as a spice and folk medicine. It has a strong, pungent taste and is one of the most popular spices worldwide. Ginger has been used for over 5,000 years in traditional medicine.',
      'medicinal_uses': '• Nausea and motion sickness relief\n• Digestive aid and stomach comfort\n• Anti-inflammatory effects\n• Cold and flu prevention\n• Pain relief (especially menstrual cramps)\n• Heart health support\n• Blood sugar regulation\n• Immune system boosting',
      'cultivation_tips': '• Plant rhizomes in rich, well-draining soil\n• Requires partial shade to full sun\n• Keep soil consistently moist but not waterlogged\n• Ideal temperature: 20-30°C (68-86°F)\n• Plant in spring after last frost\n• Harvest after 8-10 months when leaves turn yellow\n• Store harvested ginger in cool, dry place',
      'image_url': 'assets/images/plants/ginger.jpg',
      'categories': ['Medicinal', 'Spice', 'Digestive Health', 'Anti-inflammatory', 'Culinary', 'Ayurvedic'],
      'properties': {
        'type': 'Herbaceous Perennial',
        'origin': 'Southeast Asia',
        'climate': 'Tropical/Subtropical',
        'height': '60-90 cm',
        'lifespan': 'Perennial',
        'active_compounds': 'Gingerol, Shogaol, Zingerone, Paradol',
        'harvest_time': '8-10 months',
      },
    },
    'Turmeric leaf': {
      'name': 'Turmeric leaf',
      'scientific_name': 'Curcuma longa',
      'common_name': 'Turmeric Plant, Haldi, Manjal, Haridra',
      'description': 'A flowering plant of the ginger family, native to the Indian subcontinent. The rhizomes are used fresh or boiled in water and dried, after which they are ground into a deep orange-yellow powder. The leaves are also used in cooking and traditional medicine.',
      'medicinal_uses': '• Anti-inflammatory and antioxidant properties\n• Joint pain and arthritis relief\n• Heart disease prevention\n• Cancer prevention potential\n• Brain health and memory improvement\n• Depression treatment\n• Skin health and wound healing\n• Liver protection',
      'cultivation_tips': '• Plant rhizomes in rich, loamy soil with good drainage\n• Requires full sun to partial shade\n• Keep soil consistently moist\n• Ideal temperature: 20-30°C (68-86°F)\n• Plant in spring when soil is warm\n• Harvest after 7-10 months when leaves dry up\n• Boil and dry rhizomes before grinding into powder',
      'image_url': 'assets/images/plants/turmeric.jpg',
      'categories': ['Medicinal', 'Spice', 'Anti-inflammatory', 'Antioxidant', 'Culinary', 'Ayurvedic', 'Anti-cancer'],
      'properties': {
        'type': 'Herbaceous Perennial',
        'origin': 'Indian Subcontinent',
        'climate': 'Tropical/Subtropical',
        'height': '60-90 cm',
        'lifespan': 'Perennial',
        'active_compounds': 'Curcumin, Demethoxycurcumin, Bisdemethoxycurcumin',
        'harvest_time': '7-10 months',
      },
    },
    'Neem leaf': {
      'name': 'Neem leaf',
      'scientific_name': 'Azadirachta indica',
      'common_name': 'Neem Tree, Margosa, Nimba, Indian Lilac',
      'description': 'A fast-growing tree that can reach a height of 15-20 meters. Known as the "village pharmacy" in India, every part of the neem tree has medicinal properties. The leaves are bitter but highly valued for their therapeutic benefits and are used in traditional medicine.',
      'medicinal_uses': '• Skin disorders and wound healing\n• Blood purification and detoxification\n• Diabetes management\n• Dental health and oral hygiene\n• Anti-malarial properties\n• Immune system strengthening\n• Anti-fungal and anti-bacterial effects\n• Hair and scalp health',
      'cultivation_tips': '• Plant in well-draining soil with good organic matter\n• Requires full sun for optimal growth\n• Water regularly during first year, then drought-tolerant\n• Ideal temperature: 20-35°C (68-95°F)\n• Prune regularly to maintain shape\n• Harvest leaves throughout the year\n• Very hardy and pest-resistant',
      'image_url': 'assets/images/plants/neem.jpg',
      'categories': ['Medicinal', 'Tree', 'Anti-diabetic', 'Skin Care', 'Blood Purifier', 'Ayurvedic', 'Pest Control'],
      'properties': {
        'type': 'Evergreen Tree',
        'origin': 'Indian Subcontinent',
        'climate': 'Tropical/Subtropical',
        'height': '15-20 meters',
        'lifespan': 'Perennial',
        'active_compounds': 'Azadirachtin, Nimbin, Nimbidin, Quercetin',
        'harvest_time': 'Year-round',
      },
    },
    'Betel leaf': {
      'name': 'Betel leaf',
      'scientific_name': 'Piper betle',
      'common_name': 'Betel Vine, Paan, Tambula, Vettila',
      'description': 'A perennial creeper with glossy, heart-shaped leaves. The leaves are commonly used in traditional practices and are known for their aromatic and medicinal properties. They are often used in religious ceremonies and as a mouth freshener.',
      'medicinal_uses': '• Digestive health and stomach disorders\n• Respiratory health and cough relief\n• Anti-inflammatory properties\n• Wound healing and skin health\n• Oral health and fresh breath\n• Anti-microbial effects\n• Blood circulation improvement\n• Stress relief',
      'cultivation_tips': '• Plant in rich, well-draining soil with organic matter\n• Requires partial shade to full sun\n• Keep soil consistently moist\n• Ideal temperature: 20-30°C (68-86°F)\n• Provide support for climbing\n• Harvest leaves when mature but tender\n• Prune regularly to encourage new growth',
      'image_url': 'assets/images/plants/betel_leaf.jpg',
      'categories': ['Medicinal', 'Vine', 'Digestive Health', 'Oral Health', 'Ayurvedic', 'Traditional'],
      'properties': {
        'type': 'Perennial Creeper',
        'origin': 'Southeast Asia',
        'climate': 'Tropical/Subtropical',
        'height': 'Climbing vine',
        'lifespan': 'Perennial',
        'active_compounds': 'Eugenol, Chavicol, Hydroxychavicol, Betelphenol',
        'harvest_time': 'Year-round',
      },
    },
    'Lemon leaf': {
      'name': 'Lemon leaf',
      'scientific_name': 'Citrus limon',
      'common_name': 'Lemon Tree, Nimbu, Elumichai, Citron',
      'description': 'A small evergreen tree native to Asia. The leaves are aromatic and contain essential oils that have various medicinal properties. Lemon trees are known for their fragrant flowers and acidic fruits, and the leaves are used in traditional medicine and cooking.',
      'medicinal_uses': '• Digestive health and stomach disorders\n• Respiratory health and cough relief\n• Anti-inflammatory properties\n• Immune system boosting\n• Skin health and wound healing\n• Anti-microbial effects\n• Blood pressure regulation\n• Stress relief and relaxation',
      'cultivation_tips': '• Plant in well-draining, slightly acidic soil\n• Requires full sun for optimal fruit production\n• Water regularly but avoid waterlogging\n• Ideal temperature: 15-30°C (59-86°F)\n• Fertilize with citrus-specific fertilizer\n• Prune to maintain shape and encourage growth\n• Protect from frost in winter',
      'image_url': 'assets/images/plants/lemon.jpg',
      'categories': ['Medicinal', 'Citrus', 'Digestive Health', 'Immune Support', 'Culinary', 'Ayurvedic'],
      'properties': {
        'type': 'Evergreen Tree',
        'origin': 'Asia',
        'climate': 'Tropical/Subtropical',
        'height': '3-6 meters',
        'lifespan': 'Perennial',
        'active_compounds': 'Limonene, Citral, Linalool, Geraniol',
        'harvest_time': 'Year-round',
      },
    },
  };

  // Get plant data by name
  static Map<String, dynamic>? getPlantData(String plantName) {
    return _plantDatabase[plantName];
  }

  // Get all available plant names
  static List<String> getAllPlantNames() {
    return _plantDatabase.keys.toList();
  }

  // Check if plant exists in database
  static bool hasPlant(String plantName) {
    return _plantDatabase.containsKey(plantName);
  }

  // Convert plant data to Plant model
  static Plant? getPlantModel(String plantName, double confidence) {
    final plantData = getPlantData(plantName);
    if (plantData == null) return null;

    return Plant(
      id: plantName.toLowerCase().replaceAll(' ', '_'),
      name: plantData['name'],
      scientificName: plantData['scientific_name'],
      commonName: plantData['common_name'],
      description: plantData['description'],
      medicinalUses: plantData['medicinal_uses'],
      cultivationTips: plantData['cultivation_tips'],
      imageUrl: plantData['image_url'],
      categories: List<String>.from(plantData['categories']),
      properties: Map<String, dynamic>.from(plantData['properties']),
      confidence: confidence,
    );
  }
}
