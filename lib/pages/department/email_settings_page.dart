import 'package:flutter/material.dart';

class EmailSettingsPage extends StatefulWidget {
  const EmailSettingsPage({super.key});

  @override
  State<EmailSettingsPage> createState() => _EmailSettingsPageState();
}

class _EmailSettingsPageState extends State<EmailSettingsPage> {
  bool _autoReplies = true;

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
          'Email Settings',
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(context, 'Email Address'),
            _buildTextField(context,
                label: 'Sender Name',
                hint: 'Enter sender name'),
            _buildTextField(context,
                label: 'Department Email',
                hint: 'Enter department email'),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Signature'),
            _buildTextField(
              context,
              label: 'Email Footer',
              hint: 'Enter email signature footer',
              maxLines: 4,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0, left: 16.0, right: 16.0),
              child: Text(
                'This signature will automatically appear at the bottom of all outgoing departmental emails.',
                style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey.shade600, fontSize: 12),
              ),
            ),
            const SizedBox(height: 24),
            _buildSwitchTile(
              context,
              title: 'Auto-Replies',
              value: _autoReplies,
              onChanged: (bool value) {
                setState(() {
                  _autoReplies = value;
                });
              },
            ),
            if (_autoReplies) ...[
              const SizedBox(height: 16),
              _buildTextField(context,
                  label: 'Subject Line',
                  hint: 'Enter auto-reply subject'),
              _buildTextField(context,
                  label: 'Message Body',
                  hint: 'Enter auto-reply message',
                  maxLines: 3),
            ],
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
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      child: Text(title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
    );
  }

  Widget _buildTextField(BuildContext context,
      {required String label, required String hint, String? initialValue, int maxLines = 1}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
          const SizedBox(height: 8),
          TextFormField(
            initialValue: initialValue,
            maxLines: maxLines,
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey.shade400),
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

  Widget _buildSwitchTile(
    BuildContext context, {
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return SwitchListTile(
      title: Text(title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isDarkMode ? Colors.white : Colors.black87)),
      value: value,
      onChanged: onChanged,
      activeTrackColor: const Color(0xFF008080).withAlpha(120),
      activeThumbColor: const Color(0xFF008080),
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
    );
  }
}
