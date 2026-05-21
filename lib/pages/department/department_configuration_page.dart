import 'package:flutter/material.dart';

class DepartmentConfigurationPage extends StatefulWidget {
  const DepartmentConfigurationPage({super.key});

  @override
  State<DepartmentConfigurationPage> createState() => _DepartmentConfigurationPageState();
}

class _DepartmentConfigurationPageState extends State<DepartmentConfigurationPage> {
  bool _weeklyDigest = true;
  bool _studentMessages = false;
  String _notificationChannel = 'Email';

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
          'Department Configuration',
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(context, 'General Information'),
            _buildTextField(context, label: 'Department Name', initialValue: 'Alumni Relations'),
            _buildTextField(context, label: 'Contact Email', initialValue: 'alumni.admin@university.edu'),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Communication Defaults'),
            _buildDropdownField(
              context,
              label: 'Default Notification Channel',
              value: _notificationChannel,
              items: ['Email', 'Push Notification', 'Both'],
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _notificationChannel = newValue;
                  });
                }
              },
            ),
            _buildSwitchTile(
              context,
              title: 'Weekly Digest',
              subtitle: 'Receive a weekly summary of activities',
              value: _weeklyDigest,
              onChanged: (bool value) {
                setState(() {
                  _weeklyDigest = value;
                });
              },
            ),
            _buildSwitchTile(
              context,
              title: 'Student Messages',
              subtitle: 'Allow direct messages from students',
              value: _studentMessages,
              onChanged: (bool value) {
                setState(() {
                  _studentMessages = value;
                });
              },
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF008080),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                child: const Text('Save Changes'),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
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

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      child: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
    );
  }

  Widget _buildTextField(BuildContext context, {required String label, required String initialValue}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white70 : Colors.black87)),
          const SizedBox(height: 8),
          TextFormField(
            initialValue: initialValue,
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
            decoration: InputDecoration(
              filled: true,
              fillColor: isDarkMode ? const Color(0xFF161B22) : Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField(
    BuildContext context, {
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white70 : Colors.black87)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            decoration: BoxDecoration(
              color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: value,
                isExpanded: true,
                dropdownColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
                icon: Icon(Icons.arrow_drop_down, color: isDarkMode ? Colors.white54 : Colors.grey),
                items: items.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87)),
                  );
                }).toList(),
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return SwitchListTile(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
      subtitle: Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey.shade600)),
      value: value,
      onChanged: onChanged,
      activeTrackColor: const Color(0xFF008080).withAlpha(120),
      activeThumbColor: const Color(0xFF008080),
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
    );
  }
}
