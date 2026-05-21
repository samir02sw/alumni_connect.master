import 'edit_profile_page.dart';
import 'help_and_support_page.dart';
import 'notification_settings_page.dart';
import 'privacy_controls_page.dart';
import '../auth/login_page.dart';
import 'package:alumni_connect/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  final Map<String, dynamic> currentProfileData;
  final ValueChanged<Map<String, dynamic>> onProfileUpdated;

  const SettingsPage({
    super.key, 
    required this.currentProfileData,
    required this.onProfileUpdated,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late Map<String, dynamic> _localProfileData;

  @override
  void initState() {
    super.initState();
    _localProfileData = Map<String, dynamic>.from(widget.currentProfileData);
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        children: [
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF161B22) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildSettingsTile(Icons.person_outline, 'Edit Profile', () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditProfilePage(
                        initialName: _localProfileData['name'] ?? '',
                        initialClass: _localProfileData['class'] ?? '',
                        initialDegree: _localProfileData['degree'] ?? '',
                        initialInstitution: _localProfileData['institution'] ?? '',
                        initialJobTitle: _localProfileData['jobTitle'] ?? '',
                        initialCompany: _localProfileData['company'] ?? '',
                        initialEmail: _localProfileData['email'] ?? '',
                        initialPhone: _localProfileData['phone'] ?? '',
                        initialImagePath: _localProfileData['imagePath'],
                      ),
                    ),
                  );
                  
                  if (result != null) {
                    setState(() {
                      _localProfileData.addAll(Map<String, dynamic>.from(result));
                    });
                    widget.onProfileUpdated(result);
                  }
                }),
                Divider(height: 1, color: Theme.of(context).brightness == Brightness.dark ? Colors.white10 : Colors.grey[200]),
                _buildSettingsTile(Icons.notifications_none_outlined, 'Notification Settings', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationSettingsPage()));
                }),
                Divider(height: 1, color: Theme.of(context).brightness == Brightness.dark ? Colors.white10 : Colors.grey[200]),
                _buildSettingsTile(Icons.lock_outline, 'Privacy Controls', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivacyControlsPage()));
                }),
                Divider(height: 1, color: Theme.of(context).brightness == Brightness.dark ? Colors.white10 : Colors.grey[200]),
                _buildDarkModeTile(themeProvider, themeProvider.isDarkMode),
                Divider(height: 1, color: Theme.of(context).brightness == Brightness.dark ? Colors.white10 : Colors.grey[200]),
                _buildSettingsTile(Icons.help_outline, 'Help & Support', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const HelpAndSupportPage()));
                }),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildLogoutButton(),
        ],
      ),
    );
  }

  Widget _buildDarkModeTile(ThemeProvider themeProvider, bool isDarkMode) {
    return ListTile(
      leading: const Icon(Icons.dark_mode_outlined),
      title: const Text('Dark Mode'),
      trailing: Switch(
        value: isDarkMode,
        onChanged: (value) {
          themeProvider.toggleTheme();
        },
        activeThumbColor: const Color(0xFF008080),
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildLogoutButton() {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage(title: 'Alumni Login')),
          (Route<dynamic> route) => false,
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red.withAlpha(26),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        minimumSize: const Size(double.infinity, 50),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.logout, color: Colors.red, size: 20),
          SizedBox(width: 8),
          Text('Log Out', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
