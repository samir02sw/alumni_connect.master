import '../auth/login_page.dart';
import 'department_configuration_page.dart';
import 'email_settings_page.dart';
import 'help_and_support_page.dart';
import 'manage_alumni_data_page.dart';
import 'notification_preferences_page.dart';
import 'report_an_issue_page.dart';
import 'package:alumni_connect/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DepartmentSettingsPage extends StatelessWidget {
  const DepartmentSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader('Department Management'),
          _buildSettingsTile(icon: Icons.settings_outlined, title: 'Department Configuration', onTap: () {
             Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DepartmentConfigurationPage()),
            );
          }),
          _buildSettingsTile(icon: Icons.people_outline, title: 'Manage Alumni Data', onTap: () {
             Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ManageAlumniDataPage()),
            );
          }),
          const SizedBox(height: 24),
          _buildSectionHeader('Communication'),
          _buildSettingsTile(icon: Icons.notifications_outlined, title: 'Notification Preferences', onTap: () {
             Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NotificationPreferencesPage()),
            );
          }),
          _buildSettingsTile(icon: Icons.email_outlined, title: 'Email Settings', onTap: () {
             Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const EmailSettingsPage()),
            );
          }),
          const SizedBox(height: 24),
           _buildSectionHeader('Appearance'),
          SwitchListTile(
            title: const Text('Dark Mode', style: TextStyle(fontWeight: FontWeight.w500)),
            value: themeProvider.themeMode == ThemeMode.dark,
            onChanged: (value) {
              themeProvider.toggleTheme();
            },
            secondary: Icon(Icons.dark_mode_outlined, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('Support'),
          _buildSettingsTile(icon: Icons.help_outline, title: 'Help & Support', onTap: () {
             Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HelpAndSupportPage()),
            );
          }),
          _buildSettingsTile(icon: Icons.flag_outlined, title: 'Report an Issue', onTap: () {
             Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ReportAnIssuePage()),
            );
          }),
          const SizedBox(height: 32),
          ElevatedButton(
             onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage(title: 'Department Login')),
                (Route<dynamic> route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 8.0, top: 16.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildSettingsTile({required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey.shade600),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
