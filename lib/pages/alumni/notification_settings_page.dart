import 'package:flutter/material.dart';

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  // State for the toggles
  bool _eventReminders = true;
  bool _newExperiencePosts = true;
  bool _documentStatusUpdates = false;
  bool _messages = true;
  bool _inApp = true;
  bool _email = true;
  bool _pushNotifications = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Notification Settings', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        children: [
          _buildSectionHeader('NOTIFY ME ABOUT'),
          Container(
            decoration: BoxDecoration(
              color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildSwitchTile(context, 'Event Reminders', _eventReminders, (value) => setState(() => _eventReminders = value)),
                Divider(height: 1, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
                _buildSwitchTile(context, 'New Experience Posts', _newExperiencePosts, (value) => setState(() => _newExperiencePosts = value)),
                Divider(height: 1, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
                _buildSwitchTile(context, 'Document Status Updates', _documentStatusUpdates, (value) => setState(() => _documentStatusUpdates = value)),
                Divider(height: 1, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
                _buildSwitchTile(context, 'Messages', _messages, (value) => setState(() => _messages = value)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('PREFERRED CHANNELS'),
          Container(
            decoration: BoxDecoration(
              color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildSwitchTile(context, 'In-app', _inApp, (value) => setState(() => _inApp = value)),
                Divider(height: 1, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
                _buildSwitchTile(context, 'Email', _email, (value) => setState(() => _email = value)),
                Divider(height: 1, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
                _buildSwitchTile(context, 'Push Notifications', _pushNotifications, (value) => setState(() => _pushNotifications = value)),
              ],
            ),
          ),
        ],
      ),
       bottomNavigationBar: Padding(
         padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: ElevatedButton(
            onPressed: () {
               Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: Colors.white,
              elevation: 8,
              shadowColor: theme.colorScheme.primary.withOpacity(0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Save Changes', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
       ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, top: 16.0),
      child: Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildSwitchTile(BuildContext context, String title, bool value, ValueChanged<bool> onChanged) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return SwitchListTile(
      title: Text(title, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87, fontWeight: FontWeight.w500)),
      value: value,
      onChanged: onChanged,
      activeTrackColor: const Color(0xFF008080),
    );
  }
}
