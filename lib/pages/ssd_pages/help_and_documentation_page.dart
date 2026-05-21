import 'package:flutter/material.dart';

class HelpAndDocumentationPage extends StatelessWidget {
  const HelpAndDocumentationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Help & Documentation', style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
            child: TextField(
              style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87),
              decoration: InputDecoration(
                hintText: 'Search FAQs, guides, and docs...',
                hintStyle: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey),
                prefixIcon: Icon(Icons.search, color: isDarkMode ? Colors.white54 : Colors.grey),
                filled: true,
                fillColor: isDarkMode ? const Color(0xFF161B22) : Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                _buildSectionHeader(context, 'Frequently Asked Questions'),
                _buildHelpTile(context, Icons.help_outline, 'How to verify new alumni?'),
                _buildHelpTile(context, Icons.help_outline, 'Resetting user passwords'),
                _buildHelpTile(context, Icons.help_outline, 'Managing event permissions'),
                const SizedBox(height: 16),
                _buildSectionHeader(context, 'User Guides'),
                _buildHelpTile(context, Icons.description_outlined, 'SSD Admin Handbook', subtitle: 'PDF • 2.4 MB'),
                _buildHelpTile(context, Icons.description_outlined, 'Platform Navigation Guide', subtitle: 'PDF • 1.1 MB'),
                const SizedBox(height: 16),
                _buildSectionHeader(context, 'Contact Support'),
                _buildHelpTile(context, Icons.email_outlined, 'Email Support', subtitle: 'admin-support@alumniconnect.com'),
                _buildHelpTile(context, Icons.phone_outlined, 'Phone Support', subtitle: 'Mon-Fri, 9am - 6pm EST'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, top: 16.0),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  Widget _buildHelpTile(BuildContext context, IconData icon, String title, {String? subtitle}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF008080)),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500, color: isDarkMode ? Colors.white : Colors.black87)),
      subtitle: subtitle != null ? Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey)) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {},
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: ElevatedButton.icon(
            icon: const Icon(Icons.headset_mic_outlined),
            label: const Text('Contact Support Team'),
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF008080),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        BottomNavigationBar(
          currentIndex: 3, 
          type: BottomNavigationBarType.fixed,
          backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
          selectedItemColor: const Color(0xFF008080),
          unselectedItemColor: isDarkMode ? Colors.white38 : Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.format_list_bulleted_outlined), label: 'Applications'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Events'),
            BottomNavigationBarItem(icon: Icon(Icons.notifications_outlined), label: 'Notifications'),
            BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
          ],
        ),
      ],
    );
  }
}
