import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isDarkMode = false;
  bool notificationsEnabled = true;
  String selectedLanguage = 'English';

  final List<String> languages = ['English', 'Français', 'العربية'];

  // Palette colors
  final Color lightBackground = Color(0xFFE5E0D8);
  final Color darkBackground = Color(0xFF4C6444);
  final Color lightAppBar = Color(0xFFACB087);
  final Color darkAppBar = Color(0xFF809671);
  final Color accentColor = Color(0xFF95714F);
  final Color dropdownColorLight = Color(0xFFEADED0);
  final Color dropdownColorDark = Color(0xFF809671);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode ? darkBackground : lightBackground,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: isDarkMode ? darkAppBar : lightAppBar,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Dark Mode Toggle
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: isDarkMode,
              activeThumbColor: accentColor,
              onChanged: (value) {
                setState(() {
                  isDarkMode = value;
                });
              },
            ),

            // Notifications Toggle
            SwitchListTile(
              title: const Text('Notifications'),
              value: notificationsEnabled,
              activeThumbColor: accentColor,
              onChanged: (value) {
                setState(() {
                  notificationsEnabled = value;
                });
              },
            ),

            // Language Dropdown
            ListTile(
              title: const Text('Language'),
              trailing: DropdownButton<String>(
                value: selectedLanguage,
                dropdownColor: isDarkMode
                    ? dropdownColorDark
                    : dropdownColorLight,
                items: languages.map((lang) {
                  return DropdownMenuItem(value: lang, child: Text(lang));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedLanguage = value!;
                  });
                },
              ),
            ),

            const Spacer(),

            // Logout Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              onPressed: () {
                // Add logout logic here if needed
              },
            ),
          ],
        ),
      ),
    );
  }
}
