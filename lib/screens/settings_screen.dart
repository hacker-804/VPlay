import 'package:flutter/material.dart';
import '../main.dart'; // Import NetflixColors

class SettingsScreen extends StatefulWidget {
  final VoidCallback onBack;
  const SettingsScreen({super.key, required this.onBack});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // State variables
  String safetyLevel = 'family';
  bool skipViolence = true;
  bool skipNudity = true;
  bool muteAbusive = true;
  bool notifications = true;
  bool autoplay = false;
  bool dataSync = true;
  bool culturalSensitivity = true;
  
  // Parental Control Settings
  Map<String, bool> ageRestrictions = {
    'All Ages': true,
    '7+': true,
    '13+': true,
    '16+': false,
    '18+': false,
  };
  
  bool requirePin = false;
  String pinCode = '';
  bool timeRestrictions = false;
  TimeOfDay bedtimeStart = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay bedtimeEnd = const TimeOfDay(hour: 6, minute: 0);

  String language = 'en';
  String subtitleLanguage = 'en';
  
  // Mock user data (in real app, get this from Firebase)
  String userName = 'Alex Johnson';
  String userEmail = 'alex@example.com';
  String profileImage = '👤';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NetflixColors.netflixBlack,
      appBar: AppBar(
        title: const Text("Settings", style: TextStyle(color: NetflixColors.netflixWhite)),
        backgroundColor: NetflixColors.netflixBlack,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: NetflixColors.netflixWhite),
          onPressed: widget.onBack,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // User Profile Section
          _buildUserProfile(),
          
          const SizedBox(height: 20),
          _buildDivider(),

          // Account Section
          _buildSectionTitle(Icons.person, "Account"),
          _buildTile(
            "Profile Information",
            "Update your name, email, and password",
            onTap: () => _showProfileDialog(),
          ),
          _buildTile(
            "Parental Controls",
            "Manage family safety settings", 
            icon: Icons.lock,
            onTap: () => _showParentalControls(),
          ),

          const SizedBox(height: 20),
          _buildDivider(),

          // Safety Preferences
          _buildSectionTitle(Icons.shield, "Safety Preferences"),
          // Use simpler approach for radio buttons
          _buildSafetyLevelSelector(),
          _buildSwitch("Skip Violence", "Automatically skip violent scenes", skipViolence,
              (val) => setState(() => skipViolence = val)),
          _buildSwitch("Skip Nudity", "Automatically skip inappropriate scenes", skipNudity,
              (val) => setState(() => skipNudity = val)),
          _buildSwitch("Mute Abusive Language", "Automatically mute inappropriate language",
              muteAbusive, (val) => setState(() => muteAbusive = val)),

          const SizedBox(height: 20),
          _buildDivider(),

          // Language & Region
          _buildSectionTitle(Icons.language, "Language & Region"),
          _buildDropdown("App Language", "Choose your preferred app language", language, {
            "en": "English",
            "es": "Spanish",
            "fr": "French",
            "de": "German",
            "pt": "Portuguese",
            "ja": "Japanese",
          }, (val) => setState(() => language = val!)),
          _buildDropdown("Subtitle Language", "Default subtitle language for videos",
              subtitleLanguage, {
            "en": "English",
            "es": "Spanish",
            "fr": "French",
            "de": "German",
            "pt": "Portuguese",
            "ja": "Japanese",
            "ar": "Arabic",
            "hi": "Hindi",
          }, (val) => setState(() => subtitleLanguage = val!)),
          _buildSwitch("Cultural Sensitivity", "Filter content based on cultural norms",
              culturalSensitivity, (val) => setState(() => culturalSensitivity = val)),

          const SizedBox(height: 20),
          _buildDivider(),

          // Playback & Display
          _buildSectionTitle(Icons.play_circle, "Playback & Display"),
          _buildSwitch("Autoplay Next Episode", "Automatically play the next episode", autoplay,
              (val) => setState(() => autoplay = val)),
          _buildSwitch("Notifications", "Receive notifications about new content", notifications,
              (val) => setState(() => notifications = val)),

          const SizedBox(height: 20),
          _buildDivider(),

          // Data & Storage
          _buildSectionTitle(Icons.devices, "Data & Storage"),
          _buildSwitch("Sync Across Devices", "Keep your preferences synced", dataSync,
              (val) => setState(() => dataSync = val)),

          const SizedBox(height: 20),
          _buildDivider(),

          // Help & Support
          _buildSectionTitle(Icons.help_outline, "Help & Support"),
          _buildTile("FAQ & Help Center", "Find answers to common questions", onTap: () {}),
          _buildTile("Contact Support", "Get help from our support team", onTap: () {}),
          _buildTile("Privacy Policy", "Learn how we protect your data", onTap: () {}),
          _buildTile("Terms of Service", "Read our terms and conditions", onTap: () {}),

          const SizedBox(height: 30),

          // App Info
          Center(
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [NetflixColors.netflixRed, Colors.redAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.play_arrow, size: 30, color: Colors.white),
                ),
                const SizedBox(height: 10),
                const Text("VPlay", style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: NetflixColors.netflixWhite,
                )),
                const SizedBox(height: 4),
                const Text("Version 1.0.0", style: TextStyle(color: Colors.grey)),
                const Text("Safe Streaming, Smarter Watching", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Sign Out Button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: NetflixColors.netflixRed,
              foregroundColor: NetflixColors.netflixWhite,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            onPressed: _showSignOutConfirmation,
            child: const Text("Sign Out"),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // User Profile Widget
  Widget _buildUserProfile() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NetflixColors.netflixDarkGray,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: NetflixColors.netflixRed,
            child: Text(
              profileImage,
              style: const TextStyle(fontSize: 24),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: NetflixColors.netflixWhite,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  userEmail,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: NetflixColors.netflixRed.withAlpha(51), // 20% opacity
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: NetflixColors.netflixRed),
                  ),
                  child: const Text(
                    "Premium Member",
                    style: TextStyle(
                      fontSize: 12,
                      color: NetflixColors.netflixWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: NetflixColors.netflixRed),
            onPressed: () => _showProfileDialog(),
          ),
        ],
      ),
    );
  }

  // 🔧 Helper Widgets

  Widget _buildSectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: NetflixColors.netflixRed),
        const SizedBox(width: 8),
        Text(
          title, 
          style: const TextStyle(
            fontSize: 18, 
            fontWeight: FontWeight.bold,
            color: NetflixColors.netflixWhite,
          ),
        ),
      ],
    );
  }

  Widget _buildTile(String title, String subtitle, {
    IconData icon = Icons.chevron_right,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(color: NetflixColors.netflixWhite)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
      trailing: Icon(icon, color: Colors.grey),
      onTap: onTap,
    );
  }

  // FIXED: Simple Switch without complex properties
  Widget _buildSwitch(
      String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(color: NetflixColors.netflixWhite)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
      value: value,
      // Simple approach that works in all Flutter versions
      onChanged: onChanged,
    );
  }

  Widget _buildDropdown(
      String title, String subtitle, String value, Map<String, String> options, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: NetflixColors.netflixWhite,
        )),
        Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: NetflixColors.netflixDarkGray,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.grey.shade800),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            dropdownColor: NetflixColors.netflixDarkGray,
            style: const TextStyle(color: NetflixColors.netflixWhite),
            underline: const SizedBox(),
            items: options.entries
                .map((e) => DropdownMenuItem(
                      value: e.key,
                      child: Text(e.value, style: const TextStyle(color: NetflixColors.netflixWhite)),
                    ))
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  // FIXED: Simplified safety level selector without Radio widgets
  Widget _buildSafetyLevelSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Content Safety Level",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: NetflixColors.netflixWhite,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "Choose your preferred content filtering level",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 8),
        
        // Simple selection with buttons
        Column(
          children: [
            _buildSafetyOption("family", "Family", "Strictest filtering for all ages"),
            _buildSafetyOption("mild", "Mild", "Moderate filtering for teens+"),
            _buildSafetyOption("strict", "Strict", "Minimal filtering for adults"),
          ],
        ),
      ],
    );
  }

  Widget _buildSafetyOption(String value, String title, String description) {
    bool isSelected = safetyLevel == value;
    return GestureDetector(
      onTap: () => setState(() => safetyLevel = value),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? NetflixColors.netflixRed.withAlpha(25) : NetflixColors.netflixDarkGray,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? NetflixColors.netflixRed : Colors.grey.shade800,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? NetflixColors.netflixRed : Colors.transparent,
                border: Border.all(
                  color: isSelected ? NetflixColors.netflixRed : Colors.grey.shade600,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: NetflixColors.netflixWhite,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      thickness: 1.2, 
      height: 30,
      color: Colors.grey.shade800,
    );
  }

  // 🎯 Functionality Methods

  void _showSignOutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: NetflixColors.netflixDarkGray,
        title: const Text(
          "Sign Out",
          style: TextStyle(color: NetflixColors.netflixWhite),
        ),
        content: const Text(
          "Are you sure you want to sign out?",
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: NetflixColors.netflixRed,
            ),
            onPressed: () {
              // In real app: FirebaseAuth.instance.signOut();
              Navigator.pop(context);
              widget.onBack(); // Go back to home
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text("Signed out successfully"),
                  backgroundColor: NetflixColors.netflixRed,
                ),
              );
            },
            child: const Text("Sign Out"),
          ),
        ],
      ),
    );
  }

  void _showProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: NetflixColors.netflixDarkGray,
        title: const Text(
          "Edit Profile",
          style: TextStyle(color: NetflixColors.netflixWhite),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "Name",
                labelStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: NetflixColors.netflixBlack,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: NetflixColors.netflixWhite),
              controller: TextEditingController(text: userName),
              onChanged: (value) => userName = value,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(
                labelText: "Email",
                labelStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: NetflixColors.netflixBlack,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: NetflixColors.netflixWhite),
              controller: TextEditingController(text: userEmail),
              onChanged: (value) => userEmail = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: NetflixColors.netflixRed,
            ),
            onPressed: () {
              setState(() {});
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text("Profile updated"),
                  backgroundColor: NetflixColors.netflixRed,
                ),
              );
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  void _showParentalControls() {
    showModalBottomSheet(
      context: context,
      backgroundColor: NetflixColors.netflixDarkGray,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Parental Controls",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: NetflixColors.netflixWhite,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Manage content restrictions for family safety",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            
            // Age Restrictions
            const Text(
              "Allowed Age Ratings:",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: NetflixColors.netflixWhite,
              ),
            ),
            const SizedBox(height: 8),
            ...ageRestrictions.entries.map((entry) {
              return SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  entry.key,
                  style: const TextStyle(color: NetflixColors.netflixWhite),
                ),
                value: entry.value,
                // Simple switch without complex properties
                onChanged: (value) {
                  setState(() {
                    ageRestrictions[entry.key] = value;
                  });
                },
              );
            }),
            
            const SizedBox(height: 20),
            
            // PIN Protection
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                "Require PIN for Changes",
                style: TextStyle(color: NetflixColors.netflixWhite),
              ),
              subtitle: const Text(
                "Prevent unauthorized changes to settings",
                style: TextStyle(color: Colors.grey),
              ),
              value: requirePin,
              onChanged: (value) {
                setState(() {
                  requirePin = value;
                  if (value) {
                    _showPinDialog();
                  }
                });
              },
            ),
            
            const SizedBox(height: 20),
            
            // Time Restrictions
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                "Bedtime Restrictions",
                style: TextStyle(color: NetflixColors.netflixWhite),
              ),
              subtitle: const Text(
                "Limit viewing during certain hours",
                style: TextStyle(color: Colors.grey),
              ),
              value: timeRestrictions,
              onChanged: (value) {
                setState(() {
                  timeRestrictions = value;
                  if (value) {
                    _showTimePicker(context, true);
                  }
                });
              },
            ),
            
            const SizedBox(height: 30),
            
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: NetflixColors.netflixRed,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text("Save Settings"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showPinDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: NetflixColors.netflixDarkGray,
        title: const Text(
          "Set PIN",
          style: TextStyle(color: NetflixColors.netflixWhite),
        ),
        content: TextField(
          decoration: InputDecoration(
            labelText: "4-digit PIN",
            labelStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: NetflixColors.netflixBlack,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: BorderSide.none,
            ),
          ),
          style: const TextStyle(color: NetflixColors.netflixWhite, fontSize: 24),
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
          onChanged: (value) => pinCode = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: NetflixColors.netflixRed,
            ),
            onPressed: () {
              if (pinCode.length == 4) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text("PIN set successfully"),
                    backgroundColor: NetflixColors.netflixRed,
                  ),
                );
              }
            },
            child: const Text("Set PIN"),
          ),
        ],
      ),
    );
  }

  Future<void> _showTimePicker(BuildContext context, bool isStart) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStart ? bedtimeStart : bedtimeEnd,
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: NetflixColors.netflixRed,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      setState(() {
        if (isStart) {
          bedtimeStart = picked;
        } else {
          bedtimeEnd = picked;
        }
      });
    }
  }
}