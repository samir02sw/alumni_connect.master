import '../auth/login_page.dart';
import 'app_configurations_page.dart';
import 'help_and_documentation_page.dart';
import 'notification_defaults_page.dart';
import 'user_roles_and_permissions_page.dart';
import 'package:flutter/material.dart';

class SsdAdminSettingsPage extends StatelessWidget {
  const SsdAdminSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionHeader('General'),
          _buildSettingsTile(
            context: context,
            icon: Icons.settings_outlined,
            title: 'App Configurations',
            subtitle: 'Manage app-wide settings',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AppConfigurationsPage()),
              );
            },
          ),
          _buildSettingsTile(
            context: context,
            icon: Icons.people_outline,
            title: 'User Roles & Permissions',
            subtitle: 'Manage admin and user access',
            onTap: () {
               Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UserRolesAndPermissionsPage()),
              );
            },
          ),
          _buildSettingsTile(
            context: context,
            icon: Icons.notifications_outlined,
            title: 'Notification Defaults',
            subtitle: 'Channels & templates',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotificationDefaultsPage()),
              );
            },
          ),
          const SizedBox(height: 16),
          _buildSectionHeader('Support'),
          _buildSettingsTile(
            context: context,
            icon: Icons.help_outline,
            title: 'Help & Documentation',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HelpAndDocumentationPage()),
              );
            },
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage(title: 'SSD Admin Login')),
                (Route<dynamic> route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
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
      padding: const EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey),
      ),
    );
  }

  Widget _buildSettingsTile({required BuildContext context, required IconData icon, required String title, String? subtitle, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
