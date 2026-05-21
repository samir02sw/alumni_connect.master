import 'package:flutter/material.dart';

class NotificationSentPage extends StatelessWidget {
  const NotificationSentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            children: [
              const SizedBox(height: 48), // Added padding for spacing
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.blue.withAlpha(51),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check, color: Colors.blue[300], size: 40),
              ),
              const SizedBox(height: 24),
              const Text(
                'Notification Sent Successfully!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Your message has been queued and is being delivered to the selected recipients.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[400]),
              ),
              const SizedBox(height: 24),
              _buildNotificationDetailsCard(),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Pop the success page
                    Navigator.of(context).pop();
                  },
                  child: const Text('Send Another Notification'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  // Pop both success and compose pages
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                },
                child: const Text('Return to Dashboard'),
              ),
               const SizedBox(height: 48), // Added padding for spacing
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationDetailsCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('TITLE', 'Grand Alumni Reunion 2024'),
            _buildDetailRow('TARGET AUDIENCE', 'All Alumni, Faculty Members'),
            _buildChannelRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildChannelRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CHANNELS', style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          const SizedBox(height: 8),
          const Wrap(
            spacing: 8.0,
            children: [
              Chip(label: Text('App'), avatar: Icon(Icons.notifications, size: 16)),
              Chip(label: Text('WhatsApp'), avatar: Icon(Icons.chat_bubble, size: 16)),
              Chip(label: Text('Email'), avatar: Icon(Icons.email, size: 16)),
            ],
          ),
        ],
      ),
    );
  }
}
