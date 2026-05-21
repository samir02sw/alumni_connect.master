import 'package:flutter/material.dart';

class DepartmentConfigurationPage extends StatefulWidget {
  const DepartmentConfigurationPage({super.key});

  @override
  State<DepartmentConfigurationPage> createState() => _DepartmentConfigurationPageState();
}

class _DepartmentConfigurationPageState extends State<DepartmentConfigurationPage> {
  String _defaultChannel = 'Email';
  bool _weeklyDigest = true;
  bool _studentMessages = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Department Configuration', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        children: [
          _buildSectionHeader('General Information'),
          _buildTextField(label: 'Department Name', initialValue: 'Alumni Relations'),
          _buildTextField(label: 'Contact Email', initialValue: 'alumni.admin@university.edu'),
          const SizedBox(height: 24),
          _buildSectionHeader('Communication Defaults'),
          _buildDropdown(),
          const SizedBox(height: 8),
          _buildSwitchTile(
            title: 'Weekly Digest',
            subtitle: 'Receive a weekly summary of activities',
            value: _weeklyDigest,
            onChanged: (value) => setState(() => _weeklyDigest = value),
          ),
          _buildSwitchTile(
            title: 'Student Messages',
            subtitle: 'Allow direct messages from students',
            value: _studentMessages,
            onChanged: (value) => setState(() => _studentMessages = value),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF008080),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Save Changes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey)),
    );
  }

  Widget _buildTextField({required String label, required String initialValue}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: initialValue,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Default Notification Channel', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: _defaultChannel,
          onChanged: (String? newValue) {
            setState(() {
              _defaultChannel = newValue!;
            });
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          ),
          items: <String>['Email', 'In-app', 'Push Notification']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSwitchTile({required String title, required String subtitle, required bool value, required ValueChanged<bool> onChanged}) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
      value: value,
      onChanged: onChanged,
      activeThumbColor: const Color(0xFF008080),
      contentPadding: EdgeInsets.zero,
    );
  }
}
