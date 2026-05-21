import 'package:flutter/material.dart';

class NotificationDefaultsPage extends StatefulWidget {
  const NotificationDefaultsPage({super.key});

  @override
  State<NotificationDefaultsPage> createState() => _NotificationDefaultsPageState();
}

class _NotificationDefaultsPageState extends State<NotificationDefaultsPage> {
  bool _marketingAndNewsletters = true;
  bool _eventInvitations = true;
  bool _inAppPush = true;
  bool _email = true;
  bool _whatsApp = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Defaults'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        children: [
          _buildSectionHeader('New User Preferences'),
          _buildCard([
            _buildSwitchTile(
              title: 'Marketing & Newsletters',
              subtitle: 'Auto-subscribe new alumni',
              value: _marketingAndNewsletters,
              onChanged: (value) => setState(() => _marketingAndNewsletters = value),
              icon: Icons.check_box_outline_blank,
            ),
            const Divider(height: 1),
            _buildSwitchTile(
              title: 'Event Invitations',
              subtitle: 'Alerts for upcoming events',
              value: _eventInvitations,
              onChanged: (value) => setState(() => _eventInvitations = value),
              icon: Icons.event_available_outlined,
            ),
          ]),
          _buildSectionHeader('Active Channels'),
          _buildCard([
            _buildSwitchTile(
              title: 'In-App / Push',
              value: _inAppPush,
              onChanged: (value) => setState(() => _inAppPush = value),
              icon: Icons.phone_android_outlined,
            ),
            const Divider(height: 1),
            _buildSwitchTile(
              title: 'Email',
              value: _email,
              onChanged: (value) => setState(() => _email = value),
              icon: Icons.email_outlined,
            ),
            const Divider(height: 1),
            _buildSwitchTile(
              title: 'WhatsApp',
              value: _whatsApp,
              onChanged: (value) => setState(() => _whatsApp = value),
              icon: Icons.chat_bubble_outline,
            ),
          ]),
          _buildSectionHeader('Templates'),
          _buildCard([
            _buildNavigationTile(Icons.article_outlined, 'Welcome Message'),
            const Divider(height: 1),
            _buildNavigationTile(Icons.article_outlined, 'Password Reset'),
          ]),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 8.0, top: 16.0),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildSwitchTile({required String title, required bool value, required ValueChanged<bool> onChanged, String? subtitle, IconData? icon}) {
    return SwitchListTile(
      secondary: icon != null ? Icon(icon, color: Theme.of(context).colorScheme.primary) : null,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      value: value,
      onChanged: onChanged,
      activeThumbColor: const Color(0xFF008080),
    );
  }

  Widget _buildNavigationTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {},
    );
  }

  Widget _buildBottomBar() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF008080),
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Save Changes', style: TextStyle(color: Colors.white)),
          ),
        ),
        BottomNavigationBar(
          currentIndex: 4, // Settings is selected
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF008080),
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
            BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Alumni'),
            BottomNavigationBarItem(icon: Icon(Icons.event_outlined), label: 'Events'),
            BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Communication'),
            BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
          ],
        ),
      ],
    );
  }
}
