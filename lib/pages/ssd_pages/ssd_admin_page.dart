import 'application_details_page.dart';
import 'compose_notification_page.dart';
import 'create_event_page.dart';
import 'ssd_admin_settings_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SsdAdminPage extends StatefulWidget {
  const SsdAdminPage({super.key});

  @override
  State<SsdAdminPage> createState() => _SsdAdminPageState();
}

class _SsdAdminPageState extends State<SsdAdminPage> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const PendingApplicationsPage(),
      CreateEventPage(onEventPublished: () => _onItemTapped(0)),
      const ComposeNotificationPage(),
      const SsdAdminSettingsPage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final pageTitles = [
      'SSD Admin',
      'Create Event',
      'Compose Notification',
      'SSD Admin Settings'
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
        automaticallyImplyLeading: false,
        title: Text(
          pageTitles[_selectedIndex],
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
        selectedItemColor: const Color(0xFF008080),
        unselectedItemColor: isDarkMode ? Colors.white38 : Colors.grey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.format_list_bulleted_outlined),
            label: 'Applications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: 'Events',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

/// Pending Applications page — now uses a real-time StreamBuilder
/// on the 'transcript_requests' collection where status == 'Pending'.
class PendingApplicationsPage extends StatelessWidget {
  const PendingApplicationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Text(
            'Pending Applications',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('transcript_requests')
                .where('status', isEqualTo: 'Pending')
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline, size: 48, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(
                          'Error loading requests:\n${snapshot.error}',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54),
                        ),
                      ],
                    ),
                  ),
                );
              }

              final docs = snapshot.data?.docs ?? [];

              if (docs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle_outline, size: 64,
                          color: isDarkMode ? Colors.white24 : Colors.grey.shade300),
                      const SizedBox(height: 16),
                      Text('No pending applications.',
                          style: TextStyle(fontSize: 16,
                              color: isDarkMode ? Colors.white38 : Colors.grey)),
                    ],
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: docs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>;
                  final alumniName = data['alumniName']?.toString() ?? 'Unknown';
                  final docType = data['documentType']?.toString() ?? 'Document Request';
                  final sapId = data['sapId']?.toString() ?? '';

                  IconData tileIcon = docType.toLowerCase().contains('transcript')
                      ? Icons.article_outlined
                      : Icons.image_outlined;

                  return _buildApplicationTile(
                    context: context,
                    icon: tileIcon,
                    title: alumniName,
                    subtitle: '$docType${sapId.isNotEmpty ? ' • $sapId' : ''}',
                    docId: doc.id,
                    data: data,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildApplicationTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required String docId,
    required Map<String, dynamic> data,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF008080).withAlpha(26),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF008080)),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
        subtitle: Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey[600])),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: isDarkMode ? Colors.white24 : Colors.grey),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ApplicationDetailsPage(
                applicantName: title,
                applicationType: subtitle,
                docId: docId,
                data: data,
              ),
            ),
          );
        },
      ),
    );
  }
}
