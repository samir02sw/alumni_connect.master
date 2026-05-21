import 'package:alumni_connect/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppConfigurationsPage extends StatefulWidget {
  const AppConfigurationsPage({super.key});

  @override
  State<AppConfigurationsPage> createState() => _AppConfigurationsPageState();
}

class _AppConfigurationsPageState extends State<AppConfigurationsPage> {
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  String _filterThreshold = 'Medium (Standard)';
  bool _externalServiceSync = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Configurations'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        children: [
          _buildSectionHeader('Theme Preferences'),
          _buildCard([
            _buildDarkModeSwitch(),
          ]),
          _buildSectionHeader('New User Defaults'),
          _buildCard([
            _buildSwitchTile('Email Notifications', _emailNotifications, (value) {
              setState(() => _emailNotifications = value);
            }),
            const Divider(height: 1),
            _buildSwitchTile('Push Notifications', _pushNotifications, (value) {
              setState(() => _pushNotifications = value);
            }),
          ]),
          _buildSectionHeader('Content Moderation'),
          _buildCard([
            _buildDropdown(),
          ]),
          _buildSectionHeader('Integrations'),
          _buildCard([
            _buildSwitchTile('External Service Sync', _externalServiceSync, (value) {
              setState(() => _externalServiceSync = value);
            }),
            const Divider(height: 1),
            _buildApiKeyField(),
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

  Widget _buildDarkModeSwitch() {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return SwitchListTile(
      title: const Text('Dark Mode'),
      subtitle: const Text('Enable dark theme for the interface'),
      value: themeProvider.themeMode == ThemeMode.dark,
      onChanged: (value) {
        themeProvider.toggleTheme();
      },
      activeTrackColor: const Color(0xFF008080),
    );
  }

  Widget _buildSwitchTile(String title, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      onChanged: onChanged,
      activeTrackColor: const Color(0xFF008080),
    );
  }

  Widget _buildDropdown() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Filter Threshold', style: TextStyle(color: Colors.grey)),
          DropdownButton<String>(
            value: _filterThreshold,
            isExpanded: true,
            underline: const SizedBox.shrink(), // Hides the underline
            onChanged: (String? newValue) {
              if (newValue != null) {
                setState(() {
                  _filterThreshold = newValue;
                });
              }
            },
            items: <String>['Low', 'Medium (Standard)', 'High']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildApiKeyField() {
    return const ListTile(
      title: Text('Service API Key'),
      subtitle: TextField(
        obscureText: true,
        decoration: InputDecoration(
          hintText: 'â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢â€¢',
          border: InputBorder.none,
        ),
      ),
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
          currentIndex: 4,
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
