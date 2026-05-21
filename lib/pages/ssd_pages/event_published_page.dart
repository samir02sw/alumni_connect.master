import 'create_event_page.dart';
import 'package:flutter/material.dart';

class EventPublishedPage extends StatelessWidget {
  const EventPublishedPage({super.key});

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
        title: Text('Event Published', style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.green.withAlpha(51),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, color: Colors.green[300], size: 40),
                ),
                const SizedBox(height: 24),
                Text(
                  'Event Published Successfully!',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: isDarkMode ? Colors.white : Colors.black),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'The event has been successfully created and is now visible to all alumni and students.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey[400]),
                ),
                const SizedBox(height: 24),
                _buildEventDetailsCard(context),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const CreateEventPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF008080),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Done'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF008080)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Create Another Event', style: TextStyle(color: Color(0xFF008080))),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Return to Event Management', style: TextStyle(color: Colors.grey)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEventDetailsCard(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      color: isDarkMode ? const Color(0xFF161B22) : Colors.grey[100],
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
        side: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Annual Alumni Dinner 2024',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black),
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              context: context,
              icon: Icons.calendar_today_outlined,
              title: 'Oct 25, 2024',
              subtitle: '7:00 PM - 10:00 PM',
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              context: context,
              icon: Icons.location_on_outlined,
              title: 'University Main Hall',
              subtitle: 'Alumni Connect Network',
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              context: context,
              icon: Icons.groups_outlined,
              title: 'General Assembly',
              subtitle: null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String? subtitle,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Icon(icon, color: isDarkMode ? Colors.white38 : Colors.grey[600], size: 20),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black)),
            if (subtitle != null)
              Text(
                subtitle,
                style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey[600], fontSize: 12),
              ),
          ],
        ),
      ],
    );
  }
}
