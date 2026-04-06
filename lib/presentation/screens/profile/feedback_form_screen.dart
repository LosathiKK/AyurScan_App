import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ayurscan_app/data/providers/theme_provider.dart';
import 'package:ayurscan_app/data/providers/language_provider.dart';
import 'package:ayurscan_app/l10n/app_localizations.dart';
import '../../../services/feedback_service.dart';

class FeedbackFormScreen extends StatefulWidget {
  const FeedbackFormScreen({super.key});

  @override
  State<FeedbackFormScreen> createState() => _FeedbackFormScreenState();
}

class _FeedbackFormScreenState extends State<FeedbackFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  
  String _selectedType = 'General Feedback';
  String _selectedPriority = 'Medium';
  bool _isSubmitting = false;

  // Feedback types that match the backend
  final List<String> _feedbackTypes = [
    'Bug Report',
    'Feature Request', 
    'General Feedback',
    'User Experience',
    'Performance Issue',
    'Content Suggestion',
    'Other'
  ];

  final List<String> _priorities = [
    'Low',
    'Medium', 
    'High',
    'Critical'
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        final localizations = AppLocalizations.of(context)!;
        final currentLanguage = languageProvider.currentLocale.languageCode;
        
        return Scaffold(
          backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
          appBar: _buildAppBar(context, localizations, themeProvider),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(localizations, themeProvider, currentLanguage),
                  const SizedBox(height: 24),
                  _buildUserInfoSection(themeProvider, currentLanguage),
                  const SizedBox(height: 16),
                  _buildFeedbackDetailsSection(themeProvider, currentLanguage),
                  const SizedBox(height: 24),
                  _buildSubmitButton(themeProvider, currentLanguage),
                  const SizedBox(height: 16),
                  _buildInfoCard(themeProvider, currentLanguage),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations localizations, ThemeProvider themeProvider) {
    return AppBar(
      title: Text(
        _getLocalizedTitle('sendFeedback', 'en'),
        style: TextStyle(
          color: themeProvider.currentTheme.colorScheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: themeProvider.currentTheme.scaffoldBackgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: themeProvider.currentTheme.colorScheme.onSurface,
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations localizations, ThemeProvider themeProvider, String currentLanguage) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF53CF1E),
            Color(0xFF4CAF50),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF53CF1E).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.feedback_outlined,
              size: 30,
              color: Color(0xFF53CF1E),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _getLocalizedTitle('weValueYourFeedback', currentLanguage),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            _getLocalizedContent('feedbackDescription', currentLanguage),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfoSection(ThemeProvider themeProvider, String currentLanguage) {
    return _buildSectionCard(
      title: _getLocalizedTitle('yourInformation', currentLanguage),
      icon: Icons.person_outline,
      themeProvider: themeProvider,
      children: [
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            labelText: '${_getLocalizedTitle('yourName', currentLanguage)} *',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: const Icon(Icons.person_outline),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return _getLocalizedContent('nameRequired', currentLanguage);
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _emailController,
          decoration: InputDecoration(
            labelText: '${_getLocalizedTitle('email', currentLanguage)} *',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: const Icon(Icons.email_outlined),
          ),
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return _getLocalizedContent('emailRequired', currentLanguage);
            }
            if (!RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(value.trim())) {
              return _getLocalizedContent('emailInvalid', currentLanguage);
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildFeedbackDetailsSection(ThemeProvider themeProvider, String currentLanguage) {
    return _buildSectionCard(
      title: _getLocalizedTitle('feedbackDetails', currentLanguage),
      icon: Icons.edit_note_outlined,
      themeProvider: themeProvider,
      children: [
        DropdownButtonFormField<String>(
          value: _selectedType,
          decoration: InputDecoration(
            labelText: '${_getLocalizedTitle('feedbackType', currentLanguage)} *',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: const Icon(Icons.category_outlined),
          ),
          items: _feedbackTypes.map((String type) {
            return DropdownMenuItem<String>(
              value: type,
              child: Text(type),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedType = newValue!;
            });
          },
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: _selectedPriority,
          decoration: InputDecoration(
            labelText: '${_getLocalizedTitle('priority', currentLanguage)} *',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: const Icon(Icons.priority_high_outlined),
          ),
          items: _priorities.map((String priority) {
            return DropdownMenuItem<String>(
              value: priority,
              child: Text(priority),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedPriority = newValue!;
            });
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _messageController,
          decoration: InputDecoration(
            labelText: '${_getLocalizedTitle('message', currentLanguage)} *',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            alignLabelWithHint: true,
            prefixIcon: const Icon(Icons.message_outlined),
          ),
          maxLines: 5,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return _getLocalizedContent('messageRequired', currentLanguage);
            }
            if (value.trim().length < 10) {
              return _getLocalizedContent('messageTooShort', currentLanguage);
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildSubmitButton(ThemeProvider themeProvider, String currentLanguage) {
    return ElevatedButton(
      onPressed: _isSubmitting ? null : _submitFeedback,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF53CF1E),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
      ),
      child: _isSubmitting 
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              ),
              const SizedBox(width: 12),
              Text(_getLocalizedTitle('submitting', currentLanguage), style: const TextStyle(fontSize: 16)),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.send),
              const SizedBox(width: 8),
              Text(_getLocalizedTitle('submitFeedback', currentLanguage), style: const TextStyle(fontSize: 16)),
            ],
          ),
    );
  }

  Widget _buildInfoCard(ThemeProvider themeProvider, String currentLanguage) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: Colors.blue.shade600, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _getLocalizedContent('feedbackInfo', currentLanguage),
              style: TextStyle(
                color: Colors.blue.shade700,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required ThemeProvider themeProvider,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: themeProvider.currentTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: themeProvider.currentTheme.dividerColor,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF53CF1E), size: 24),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: themeProvider.currentTheme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Future<void> _submitFeedback() async {
    print('🔘 Submit button clicked!');
    print('🔘 Form validation starting...');
    
    if (!_formKey.currentState!.validate()) {
      print('❌ Form validation failed - please check required fields');
      return;
    }
    
    print('✅ Form validation passed!');

    setState(() {
      _isSubmitting = true;
    });
    
    print('🔄 Starting feedback submission process...');

    try {
      // Debug: Test connection first
      print('🧪 Testing backend connection before submission...');
      final connectionOk = await FeedbackService.testConnection();
      if (!connectionOk) {
        print('❌ Backend connection test failed');
        throw Exception('Cannot connect to backend server. Please check your network connection and ensure the backend is running.');
      }
      print('✅ Backend connection test passed');

      await FeedbackService.submitFeedback(
        userName: _nameController.text.trim(),
        userEmail: _emailController.text.trim(),
        userPhone: null,
        subject: 'Feedback from ${_nameController.text.trim()}',
        message: _messageController.text.trim(),
        feedbackType: _selectedType,
        priority: _selectedPriority,
      );

      _showSuccessDialog();
    } catch (e) {
      print('❌ Feedback submission error: $e');
      _showErrorDialog('Failed to submit feedback: $e');
    } finally {
      setState(() {
        _isSubmitting = false;
      });
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 28),
              SizedBox(width: 8),
              Text('Success!'),
            ],
          ),
          content: const Text(
            'Thank you for your feedback! We have received your message and will review it soon. Your input helps us improve the app.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Go back to previous screen
              },
              child: const Text('OK', style: TextStyle(color: Colors.green)),
            ),
          ],
        );
      },
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.error, color: Colors.red, size: 28),
              SizedBox(width: 8),
              Text('Error'),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  String _getLocalizedTitle(String key, String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        switch (key) {
          case 'sendFeedback':
            return 'ප්‍රතිචාරය යවන්න';
          case 'weValueYourFeedback':
            return 'ඔබේ ප්‍රතිචාරය අපට වැදගත්ය';
          case 'yourInformation':
            return 'ඔබේ තොරතුරු';
          case 'feedbackDetails':
            return 'ප්‍රතිචාර විස්තර';
          case 'yourName':
            return 'ඔබේ නම';
          case 'email':
            return 'විද්‍යුත් තැපෑල';
          case 'feedbackType':
            return 'ප්‍රතිචාර වර්ගය';
          case 'priority':
            return 'ප්‍රමුඛතාව';
          case 'message':
            return 'පණිවිඩය';
          case 'submitting':
            return 'යවමින්...';
          case 'submitFeedback':
            return 'ප්‍රතිචාරය යවන්න';
          default:
            return key;
        }
      default:
        switch (key) {
          case 'sendFeedback':
            return 'Send Feedback';
          case 'weValueYourFeedback':
            return 'We Value Your Feedback';
          case 'yourInformation':
            return 'Your Information';
          case 'feedbackDetails':
            return 'Feedback Details';
          case 'yourName':
            return 'Your Name';
          case 'email':
            return 'Email';
          case 'feedbackType':
            return 'Feedback Type';
          case 'priority':
            return 'Priority';
          case 'message':
            return 'Message';
          case 'submitting':
            return 'Submitting...';
          case 'submitFeedback':
            return 'Submit Feedback';
          default:
            return key;
        }
    }
  }

  String _getLocalizedContent(String key, String currentLanguage) {
    switch (currentLanguage) {
      case 'si':
        switch (key) {
          case 'feedbackDescription':
            return 'අපව වැඩිදියුණු කිරීමට ඔබේ අදහස්, යෝජනා හෝ ගැටළු වාර්තා කිරීමට උදව් කරන්න.';
          case 'nameRequired':
            return 'කරුණාකර ඔබේ නම ඇතුළත් කරන්න';
          case 'emailRequired':
            return 'කරුණාකර විද්‍යුත් තැපෑල ඇතුළත් කරන්න';
          case 'emailInvalid':
            return 'කරුණාකර වලංගු විද්‍යුත් තැපෑලක් ඇතුළත් කරන්න';
          case 'messageRequired':
            return 'කරුණාකර පණිවිඩය ඇතුළත් කරන්න';
          case 'messageTooShort':
            return 'පණිවිඩය ඉතා කෙටිය (අවම 10 අකුරු)';
          case 'feedbackInfo':
            return 'ඔබේ ප්‍රතිචාරය අපගේ කණ්ඩායම විසින් සමාලෝචනය කරනු ඇත.';
          default:
            return key;
        }
      default:
        switch (key) {
          case 'feedbackDescription':
            return 'Help us improve by sharing your thoughts, suggestions, or reporting issues.';
          case 'nameRequired':
            return 'Please enter your name';
          case 'emailRequired':
            return 'Please enter your email';
          case 'emailInvalid':
            return 'Please enter a valid email address';
          case 'messageRequired':
            return 'Please enter your message';
          case 'messageTooShort':
            return 'Message is too short (minimum 10 characters)';
          case 'feedbackInfo':
            return 'Your feedback will be reviewed by our team and may be used to improve the app.';
          default:
            return key;
        }
    }
  }
}
