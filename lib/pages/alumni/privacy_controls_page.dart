import 'package:flutter/material.dart';

class PrivacyControlsPage extends StatefulWidget {
  const PrivacyControlsPage({super.key});

  @override
  State<PrivacyControlsPage> createState() => _PrivacyControlsPageState();
}

class _PrivacyControlsPageState extends State<PrivacyControlsPage> {
  // State for the toggles
  bool _academicDetailsPublic = true;
  bool _professionalDetailsPublic = false;
  String _whoCanView = 'Connections';
  bool _includeInPublicFeed = true;
  bool _shareEmail = false;
  bool _sharePhone = false;
  bool _allowAnalytics = true;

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
        title: const Text('Privacy Controls', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        children: [
          _buildSectionHeader('PROFILE VISIBILITY'),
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
                _buildSwitchTile(context, 'Academic Details Public', _academicDetailsPublic, (value) => setState(() => _academicDetailsPublic = value)),
                Divider(height: 1, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
                _buildSwitchTile(context, 'Professional Details Public', _professionalDetailsPublic, (value) => setState(() => _professionalDetailsPublic = value)),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
            child: Text(
              'Control which parts of your profile are visible to the network.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
          _buildSectionHeader('SHARED EXPERIENCES'),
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
                _buildConnectionsDropdown(context),
                Divider(height: 1, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
                _buildSwitchTile(context, 'Include in Public Feed', _includeInPublicFeed, (value) => setState(() => _includeInPublicFeed = value)),
              ],
            ),
          ),
          _buildSectionHeader('CONTACT INFORMATION'),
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
                _buildSwitchTile(context, 'Share Email Address', _shareEmail, (value) => setState(() => _shareEmail = value)),
                Divider(height: 1, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
                _buildSwitchTile(context, 'Share Phone Number', _sharePhone, (value) => setState(() => _sharePhone = value)),
              ],
            ),
          ),
          _buildSectionHeader('DATA & USAGE'),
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
            child: _buildAnalyticsTile(context),
          ),
        ],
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
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return SwitchListTile(
      title: Text(title, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87, fontWeight: FontWeight.w500)),
      value: value,
      onChanged: onChanged,
      activeTrackColor: theme.colorScheme.primary,
    );
  }

  Widget _buildConnectionsDropdown(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Who can view my experiences', style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87, fontWeight: FontWeight.w500)),
          DropdownButton<String>(
            value: _whoCanView,
            underline: const SizedBox(),
            dropdownColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
            icon: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onChanged: (String? newValue) {
              setState(() {
                _whoCanView = newValue!;
              });
            },
            items: <String>['Connections', 'Everyone', 'Only Me']
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value, style: const TextStyle(color: Colors.grey)),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsTile(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return SwitchListTile(
      title: Text('Allow Usage Analytics', style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87, fontWeight: FontWeight.w500)),
      subtitle: const Text('Help us improve Alumni Connect', style: TextStyle(color: Colors.grey, fontSize: 12)),
      value: _allowAnalytics,
      onChanged: (value) => setState(() => _allowAnalytics = value),
      activeTrackColor: theme.colorScheme.primary,
    );
  }
}
