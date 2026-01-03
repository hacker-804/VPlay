// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignUpScreen extends StatefulWidget {
  final VoidCallback onComplete;
  final VoidCallback onBack;

  const SignUpScreen({
    super.key,
    required this.onComplete,
    required this.onBack,
  });

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  int step = 1;
  bool isLoading = false;

  // Firebase instances
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // form fields
  String name = '';
  String email = '';
  String password = '';
  String age = '18-24';
  String country = 'United States';
  String language = 'English';
  String safetyLevel = 'family';
  bool skipViolence = true;
  bool skipNudity = true;
  bool muteAbusive = true;
  String subtitleLanguage = 'English';
  bool culturalSensitivity = true;

  // Form validation
  bool get isStep1Valid => name.isNotEmpty && email.isNotEmpty && password.isNotEmpty && email.contains('@') && password.length >= 6;
  bool get isStep2Valid => safetyLevel.isNotEmpty; // Safety level is always selected by default
  bool get isStep3Valid => subtitleLanguage.isNotEmpty; // Subtitle language is always selected by default

  void nextStep() {
    // Validate current step before proceeding
    switch (step) {
      case 1:
        if (!isStep1Valid) {
          _showError('Please fill in all required fields with valid information');
          return;
        }
        break;
      case 2:
        if (!isStep2Valid) {
          _showError('Please select a safety level');
          return;
        }
        break;
      case 3:
        if (!isStep3Valid) {
          _showError('Please select a subtitle language');
          return;
        }
        break;
    }

    if (step < 4) {
      setState(() => step++);
    } else {
      _createUserAccount();
    }
  }

  void prevStep() {
    if (step > 1) {
      setState(() => step--);
    } else {
      widget.onBack();
    }
  }

  Future<void> _createUserAccount() async {
    setState(() => isLoading = true);

    try {
      // 1. Create user in Firebase Authentication
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      // 2. Save user data to Firestore
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'name': name,
        'email': email,
        'age': age,
        'country': country,
        'language': language,
        'safetyLevel': safetyLevel,
        'skipViolence': skipViolence,
        'skipNudity': skipNudity,
        'muteAbusive': muteAbusive,
        'subtitleLanguage': subtitleLanguage,
        'culturalSensitivity': culturalSensitivity,
        'createdAt': FieldValue.serverTimestamp(),
      });
      
      // 3. Continue to app
      widget.onComplete();

    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Account creation failed: ${e.code}';
      if (e.code == 'weak-password') {
        errorMessage = 'Password is too weak. Use at least 6 characters.';
      } else if (e.code == 'email-already-in-use') {
        errorMessage = 'This email is already registered.';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'Invalid email address format.';
      }
      _showError(errorMessage);
    } catch (e) {
      _showError('Failed to create account. Please try again.');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  String getStepTitle() {
    switch (step) {
      case 1:
        return "Personal Information";
      case 2:
        return "Safety Settings";
      case 3:
        return "Cultural Preferences";
      case 4:
        return "Setup Complete!";
      default:
        return "";
    }
  }

  Widget buildStep() {
    switch (step) {
      case 1:
        return _buildPersonalInfo();
      case 2:
        return _buildSafetySettings();
      case 3:
        return _buildCulturalPreferences();
      case 4:
        return _buildCompleteScreen();
      default:
        return const SizedBox();
    }
  }

  Widget _buildPersonalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const Text(
          "Personal Information",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Tell us about yourself",
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 30),
        _buildTextField(
          label: "Full Name *",
          onChanged: (v) => setState(() => name = v),
        ),
        const SizedBox(height: 20),
        _buildTextField(
          label: "Email *",
          keyboardType: TextInputType.emailAddress,
          onChanged: (v) => setState(() => email = v),
          errorText: email.isNotEmpty && !email.contains('@') ? 'Enter a valid email' : null,
        ),
        const SizedBox(height: 20),
        _buildTextField(
          label: "Password *",
          isPassword: true,
          onChanged: (v) => setState(() => password = v),
          errorText: password.isNotEmpty && password.length < 6 ? 'Minimum 6 characters' : null,
        ),
        const SizedBox(height: 20),
        _buildDropdown(
          label: "Age",
          value: age,
          items: ['Under 13', '13-17', '18-24', '25-34', '35-44', '45+'],
          onChanged: (v) => setState(() => age = v ?? '18-24'),
        ),
        const SizedBox(height: 20),
        _buildDropdown(
          label: "Country",
          value: country,
          items: ['United States', 'United Kingdom', 'Canada', 'Australia'],
          onChanged: (v) => setState(() => country = v ?? 'United States'),
        ),
        const SizedBox(height: 20),
        _buildDropdown(
          label: "Language",
          value: language,
          items: ['English', 'Spanish', 'French', 'German'],
          onChanged: (v) => setState(() => language = v ?? 'English'),
        ),
        
        // Validation hint
        if (!isStep1Valid) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange),
            ),
            child: const Row(
              children: [
                Icon(Icons.info, color: Colors.orange, size: 16),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Please fill all required fields (*) to continue',
                    style: TextStyle(color: Colors.orange, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSafetySettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const Text(
          "Safety Settings",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Customize your content filtering preferences",
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 30),
        const Text(
          "Content Safety Level *",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        
        _buildRadioOption(
          value: 'family',
          title: 'Family (Strict)',
          subtitle: 'Strictest filtering for all ages',
        ),
        _buildRadioOption(
          value: 'mild',
          title: 'Mild (Moderate)',
          subtitle: 'Moderate filtering for teens+',
        ),
        _buildRadioOption(
          value: 'strict',
          title: 'Strict (Adult)',
          subtitle: 'Minimal filtering for adults',
        ),
        
        const SizedBox(height: 30),
        _buildSwitchTile(
          title: 'Skip Violence',
          subtitle: 'Automatically skip violent scenes',
          value: skipViolence,
          onChanged: (v) => setState(() => skipViolence = v!),
        ),
        _buildSwitchTile(
          title: 'Skip Nudity',
          subtitle: 'Automatically skip inappropriate scenes',
          value: skipNudity,
          onChanged: (v) => setState(() => skipNudity = v!),
        ),
        _buildSwitchTile(
          title: 'Mute Abusive Language',
          subtitle: 'Automatically mute inappropriate language',
          value: muteAbusive,
          onChanged: (v) => setState(() => muteAbusive = v!),
        ),
      ],
    );
  }

  Widget _buildCulturalPreferences() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const Text(
          "Cultural Preferences",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Set your language and cultural preferences",
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 30),
        _buildDropdown(
          label: 'Preferred Subtitle Language *',
          value: subtitleLanguage,
          items: ['English', 'Spanish', 'French', 'German', 'Portuguese', 'Japanese'],
          onChanged: (v) => setState(() => subtitleLanguage = v ?? 'English'),
        ),
        const SizedBox(height: 25),
        _buildSwitchTile(
          title: 'Cultural Sensitivity',
          subtitle: 'Filter content based on cultural norms and values',
          value: culturalSensitivity,
          onChanged: (v) => setState(() => culturalSensitivity = v!),
        ),
        const SizedBox(height: 30),
        const Text(
          'Content Preferences',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            'Local Content',
            'International',
            'Documentaries',
            'Family Shows',
            'Educational',
            'Comedy'
          ].map((c) => Chip(
            label: Text(c, style: const TextStyle(color: Colors.white)),
            backgroundColor: Colors.deepPurple.withOpacity(0.6),
            side: BorderSide.none,
          )).toList(),
        ),
      ],
    );
  }

  Widget _buildCompleteScreen() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 80,
        ),
        const SizedBox(height: 20),
        const Text(
          "All Set!",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          "Ready to create your VPlay account with your preferences",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
        const SizedBox(height: 30),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              _buildSummaryItem("Safety Level", safetyLevel),
              _buildSummaryItem("Language", language),
              _buildSummaryItem("Filters", [
                skipViolence ? 'Violence' : '',
                skipNudity ? 'Nudity' : '',
                muteAbusive ? 'Abusive Language' : ''
              ].where((f) => f.isNotEmpty).join(', ')),
            ],
          ),
        ),
        const SizedBox(height: 30),
        if (isLoading) ...[
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          const Text(
            "Creating your account...",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ],
    );
  }

  // 🔧 Helper Widgets
  Widget _buildTextField({
    required String label,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    required Function(String) onChanged,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(color: Colors.white70),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.deepPurple),
            ),
            errorText: errorText,
            errorStyle: const TextStyle(color: Colors.orange),
          ),
          style: const TextStyle(color: Colors.white),
          obscureText: isPassword,
          keyboardType: keyboardType,
          onChanged: onChanged,
        ),
        if (errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            errorText,
            style: const TextStyle(color: Colors.orange, fontSize: 12),
          ),
        ],
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            items: items.map((item) => DropdownMenuItem(
              value: item,
              child: Text(item, style: const TextStyle(color: Colors.white)),
            )).toList(),
            onChanged: onChanged,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
            ),
            dropdownColor: const Color(0xFF2E1B4C),
            style: const TextStyle(color: Colors.white),
            icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildRadioOption({required String value, required String title, required String subtitle}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: safetyLevel == value ? Colors.deepPurple : Colors.transparent,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          Radio<String>(
            value: value,
            groupValue: safetyLevel,
            onChanged: (v) => setState(() => safetyLevel = v ?? 'family'),
            fillColor: MaterialStateProperty.all(Colors.deepPurple),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.deepPurple,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              "$title:",
              style: const TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2C),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1E1E2C), Color(0xFF2E1B4C)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Header with back button and title
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: isLoading ? null : prevStep,
                    ),
                    const SizedBox(width: 16),
                    Text(
                      getStepTitle(),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                // Progress indicator
                Row(
                  children: List.generate(4, (index) {
                    return Expanded(
                      child: Container(
                        height: 4,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: step > index ? Colors.deepPurple : Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 30),
                
                // Step content
                Expanded(
                  child: SingleChildScrollView(
                    child: buildStep(),
                  ),
                ),
                
                // Continue button
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : nextStep,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            step == 4 ? 'Create VPlay Account' : 'Continue',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}