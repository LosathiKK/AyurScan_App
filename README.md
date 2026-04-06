# ayurscan_app

A new Flutter project.

## 📱 AyurScan - Ayurvedic Plant Identification App

**AyurScan** is a comprehensive mobile application designed for identifying and learning about medicinal plants used in Ayurvedic medicine, with a specific focus on Sri Lankan traditional medicine. This research project combines modern mobile technology with ancient Ayurvedic knowledge to create an accessible platform for plant identification, education, and community engagement.

## 🌿 Key Features

### 🔍 Plant Identification
- **Image Upload**: Upload photos of plants for AI-powered identification
- **AR Camera**: Real-time plant identification using augmented reality and TensorFlow Lite
- **AI-Powered Recognition**: Advanced YOLOv8-based model for accurate plant classification
- **30+ Plant Species**: Comprehensive database of Sri Lankan medicinal plants
- **Detailed Plant Information**: Comprehensive data including medicinal uses, cultivation tips, and properties

### 📚 Educational Resources
- **Ayurvedic Tips**: Categorized wellness and health tips
- **Sri Lankan Institutes**: Information about Ayurvedic educational institutions
- **Academic Resources**: Access to research papers and publications
- **Learning Materials**: Interactive content for Ayurvedic education

### 👤 User Management
- **User Profiles**: Personalized profiles with role-based access
- **My Library**: Save and organize identified plants
- **Community Features**: Share knowledge and feedback
- **Admin Dashboard**: Community management and content moderation

### 🎨 User Experience
- **Dark/Light Mode**: Adaptive theming for user preference
- **Multilingual Support**: English and Sinhala language options
- **Responsive Design**: Optimized for various screen sizes
- **Offline Capability**: Core features work without internet

## 🏗️ Technical Architecture

### Frontend (Flutter)
- **Framework**: Flutter 3.8.1+
- **State Management**: Provider pattern
- **UI Components**: Material Design 3
- **Navigation**: Bottom navigation with tab-based routing

### Backend Services
- **Authentication**: Firebase Auth
- **Database**: Cloud Firestore
- **Storage**: Firebase Storage + ImageBB (for user profile images)
- **Real-time Updates**: Firestore listeners
- **Image Hosting**: ImageBB API integration

### AI/ML Integration
- **Model**: TensorFlow Lite (YOLOv8-based)
- **Platform**: Mobile-optimized inference with real-time processing
- **Classes**: 30+ medicinal plant species with high accuracy
- **Performance**: Optimized for mobile devices with fast inference
- **Accuracy**: Continuously improving through research and validation

## 📊 Current Implementation Status

### ✅ Completed Features
- [x] User authentication and profile management
- [x] **AI-powered plant identification** using TensorFlow Lite model
- [x] **Real-time AR plant recognition** with live camera feed
- [x] **30+ medicinal plant species** recognition capability
- [x] Educational content and resources
- [x] Dark/light theme system
- [x] User library and saved plants
- [x] Community feedback system
- [x] Admin dashboard integration
- [x] **Firestore integration** for user profiles and data persistence
- [x] **ImageBB integration** for user profile image storage
- [x] **Real-time data synchronization** between app and Firestore
- [x] **User profile image upload** and management
- [x] **Diagnostic tools** for Firebase troubleshooting

### 🔄 In Development
- [ ] **Data Model Optimization**: Improving plant classification accuracy
- [ ] **Community Features**: Enhanced sharing and collaboration tools
- [ ] **Additional Plant Species**: Expanding the plant database
- [ ] **Advanced AR Features**: Enhanced real-time detection capabilities

### 📋 Research Areas
- **Machine Learning**: Optimizing plant recognition algorithms
- **Computer Vision**: Improving image preprocessing and feature extraction
- **User Experience**: Studying interaction patterns and usability
- **Cultural Integration**: Incorporating traditional knowledge systems

## 🔧 Recent Technical Implementations

### 🗄️ Database Integration
- **Cloud Firestore**: Complete integration for user profiles and plant data
- **Real-time Synchronization**: Live updates between app and database
- **Data Models**: Structured UserProfile and Plant models with proper serialization
- **CRUD Operations**: Full create, read, update, delete functionality

### 🖼️ Image Management
- **ImageBB Integration**: External image hosting for user profile pictures
- **Image Upload**: Seamless photo selection and upload workflow
- **URL Storage**: Efficient storage of image URLs in Firestore
- **Fallback Handling**: Graceful degradation when images fail to load

### 🛠️ Diagnostic Tools
- **Firebase Diagnostics**: Comprehensive connection and service testing
- **Firestore Testing**: Automated connection validation
- **Error Handling**: Robust error management and user feedback
- **Debugging Support**: Built-in troubleshooting tools for development

### 🔐 User Management
- **Profile Persistence**: User data saved and retrieved from Firestore
- **Role-based Access**: Different user roles (Student, Practitioner, etc.)
- **Image Profiles**: User profile pictures with ImageBB hosting
- **Data Validation**: Form validation and error handling

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.8.1 or higher
- Dart SDK 3.0.0 or higher
- Android Studio / VS Code
- Firebase project setup
- ImageBB account (for image hosting)

### Key Dependencies
- **firebase_core**: ^3.15.2 - Firebase core functionality
- **firebase_auth**: ^5.7.0 - User authentication
- **cloud_firestore**: ^5.4.4 - NoSQL database
- **image_picker**: ^1.0.7 - Camera and gallery access
- **http**: ^1.1.0 - HTTP requests for ImageBB
- **dio**: ^5.3.2 - Advanced HTTP client
- **tflite_flutter**: ^0.11.0 - TensorFlow Lite integration
- **provider**: ^6.1.1 - State management

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/ayurscan_app.git
   cd ayurscan_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a Firebase project
   - Enable Authentication and Firestore (Native mode)
   - Download `google-services.json` for Android
   - Configure Firebase options
   - Set up Firestore security rules

4. **ImageBB Setup**
   - Create an ImageBB account at https://imgbb.com/
   - Get your API key
   - Update the API key in `lib/services/imagebb_service.dart`

5. **Run the application**
   ```bash
   flutter run
   ```

## 📱 App Structure

```
lib/
├── data/
│   ├── models/          # Data models (Plant, UserProfile, etc.)
│   ├── providers/       # State management providers
│   └── plants/          # Plant data and information
├── presentation/
│   ├── screens/         # UI screens
│   ├── widgets/         # Reusable UI components
│   └── navigation/      # App navigation
├── services/            # Business logic and API services
│   ├── user_profile_service.dart    # User profile CRUD operations
│   ├── saved_plants_service.dart    # Plant library management
│   ├── imagebb_service.dart         # Image upload to ImageBB
│   ├── firebase_diagnostic_service.dart # Firebase troubleshooting
│   ├── yolo_services.dart           # AI/ML plant recognition
│   └── firestore_test_service.dart  # Firestore connection testing
└── main.dart           # App entry point
```

## 🔬 Research Methodology

### Data Collection
- **Plant Database**: Curated collection of Sri Lankan medicinal plants
- **Traditional Knowledge**: Integration of Ayurvedic principles
- **User Feedback**: Community-driven content validation
- **Academic Sources**: Peer-reviewed research integration

### Machine Learning Pipeline
- **Data Preprocessing**: Image enhancement and normalization
- **Model Training**: YOLOv8-based object detection with 30+ plant classes
- **Validation**: Cross-validation with botanical experts and field testing
- **Deployment**: Mobile-optimized TensorFlow Lite models with real-time inference
- **Performance**: Optimized for accuracy and speed on mobile devices

## 👥 Target Users

- **Students**: Ayurvedic and medical students
- **Practitioners**: Traditional medicine practitioners
- **Researchers**: Academic and clinical researchers
- **General Public**: Health-conscious individuals
- **Educators**: Teachers and instructors

## 🌍 Impact & Applications

### Educational Impact
- **Accessibility**: Making Ayurvedic knowledge more accessible
- **Standardization**: Creating consistent plant identification methods
- **Documentation**: Preserving traditional knowledge digitally

### Research Applications
- **Biodiversity Studies**: Plant distribution and conservation
- **Medical Research**: Traditional medicine validation
- **Cultural Preservation**: Maintaining indigenous knowledge

## 🔧 Troubleshooting

### Firebase Issues
- **Firestore Connection**: Use the diagnostic tools in Edit Profile screen
- **Authentication**: Ensure Firebase Auth is properly configured
- **Database Mode**: Make sure Firestore is in "Native mode", not "Datastore mode"
- **Security Rules**: Check Firestore security rules for proper access

### ImageBB Issues
- **API Key**: Verify your ImageBB API key is correctly set in `imagebb_service.dart`
- **Image Upload**: Check network connectivity and image file size
- **Image Display**: Ensure image URLs are properly stored in Firestore

### Common Solutions
- **Profile Not Saving**: Check Firestore connection and user authentication
- **Images Not Loading**: Verify ImageBB API key and network connection
- **Data Not Syncing**: Use diagnostic tools to test Firestore connection

## 📈 Future Development

### Short-term Goals
- [ ] Enhance community features and collaboration tools
- [ ] Add more plant species to the database
- [ ] **Image optimization** and compression
- [ ] **Offline data caching** for better performance
- [ ] **Advanced AR features** with improved overlay
- [ ] **Model accuracy improvements** through continuous training

### Long-term Vision
- [ ] Multi-language support expansion
- [ ] Integration with healthcare systems
- [ ] Research collaboration platform
- [ ] Global Ayurvedic knowledge network
- [ ] **Advanced image recognition** with multiple plant species
- [ ] **Community-driven content** validation system

## 🤝 Contributing

This is a research project. For collaboration opportunities:
- Contact the research team
- Review contribution guidelines
- Submit research proposals
- Participate in user studies

## 📄 License

This project is part of academic research. Please refer to the research institution's guidelines for usage and distribution.

## 📞 Contact

**Research Team**: [Your Research Institution]
**Project Lead**: [Your Name]
**Email**: [Your Email]
**Institution**: [Your University/Organization]

## 🙏 Acknowledgments

- Sri Lankan Ayurvedic practitioners and institutions
- Botanical experts and researchers
- Open-source community and Flutter team
- Firebase and Google Cloud services
- Research funding organizations

---

*This project represents the intersection of traditional medicine and modern technology, aiming to preserve and share the rich heritage of Ayurvedic knowledge while making it accessible to a global audience.*

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
