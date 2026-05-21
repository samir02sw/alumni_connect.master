import 'package:flutter/material.dart';

class HelpAndSupportPage extends StatelessWidget {
  const HelpAndSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : const Color(0xFFF7F9FC),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Help & Support',
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSearchBar(context),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'FREQUENTLY ASKED QUESTIONS'),
          _buildSupportTile(context, icon: Icons.article_outlined, title: 'How to approve alumni registrations?'),
          _buildSupportTile(context, icon: Icons.admin_panel_settings_outlined, title: 'Managing sub-admin permissions'),
          _buildSupportTile(context, icon: Icons.event_available_outlined, title: 'Approving department events'),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'GUIDES & TUTORIALS'),
          _buildSupportTile(context, icon: Icons.book_outlined, title: 'Department Admin Onboarding'),
          _buildSupportTile(context, icon: Icons.play_circle_outline, title: 'Video Tutorials: Event Management'),
          const SizedBox(height: 24),
          _buildSectionHeader(context, 'CONTACT SUPPORT'),
          _buildSupportTile(context, icon: Icons.email_outlined, title: 'Email Support'),
          _buildSupportTile(context, icon: Icons.call_outlined, title: 'Call Support Line'),
        ],
      ),
       bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4, // Settings tab
        onTap: (index) {},
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF008080),
        unselectedItemColor: Colors.grey.shade600,
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Alumni'),
          BottomNavigationBarItem(icon: Icon(Icons.event_outlined), label: 'Events'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Communication'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
      ),
      child: TextField(
        style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87),
        decoration: InputDecoration(
          hintText: 'Search articles, guides, or issues...',
          hintStyle: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey),
          prefixIcon: Icon(Icons.search, color: isDarkMode ? Colors.white54 : Colors.grey),
          border: InputBorder.none, // Removes the default border
          contentPadding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 10.0),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 12.0, top: 8.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white54 : Colors.grey.shade700),
      ),
    );
  }

  Widget _buildSupportTile(BuildContext context, {required IconData icon, required String title}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: Icon(icon, color: isDarkMode ? Colors.white54 : Colors.grey.shade600),
      title: Text(title, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: () {},
    );
  }
}
