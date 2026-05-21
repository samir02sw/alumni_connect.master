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
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.4 : 0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
          selectedItemColor: const Color(0xFF008080),
          unselectedItemColor: isDarkMode ? Colors.white24 : Colors.grey.shade400,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.description_rounded, size: 22),
              ),
              label: 'Requests',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.event_note_rounded, size: 22),
              ),
              label: 'Events',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.notifications_active_rounded, size: 22),
              ),
              label: 'Alerts',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.settings_suggest_rounded, size: 22),
              ),
              label: 'Settings',
            ),
          ],
        ),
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
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Review Requests',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.8,
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Manage incoming transcript and degree applications',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white30 : Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('transcript_requests')
                .where('status', isEqualTo: 'Pending')
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Color(0xFF008080)));
              }

              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline_rounded, size: 48, color: Colors.red.shade300),
                        const SizedBox(height: 16),
                        Text(
                          'Database Connection Error',
                          style: TextStyle(fontWeight: FontWeight.w800, color: isDarkMode ? Colors.white : Colors.black87),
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
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: const Color(0xFF008080).withOpacity(0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.done_all_rounded, size: 64,
                            color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
                      ),
                      const SizedBox(height: 20),
                      Text('Inbox Clean!',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800,
                              color: isDarkMode ? Colors.white24 : Colors.grey.shade300)),
                      const SizedBox(height: 8),
                      Text('No pending applications found.',
                          style: TextStyle(fontSize: 13,
                              color: isDarkMode ? Colors.white12 : Colors.grey.shade400)),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  final data = doc.data() as Map<String, dynamic>;
                  final alumniName = data['alumniName']?.toString() ?? 'Unknown';
                  final docType = data['documentType']?.toString() ?? 'Document Request';
                  final sapId = data['sapId']?.toString() ?? (data['sap id']?.toString() ?? '');

                  IconData tileIcon = docType.toLowerCase().contains('transcript')
                      ? Icons.article_rounded
                      : Icons.workspace_premium_rounded;

                  return _buildApplicationTile(
                    context: context,
                    icon: tileIcon,
                    title: alumniName,
                    subtitle: docType,
                    id: sapId,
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
    required String id,
    required String docId,
    required Map<String, dynamic> data,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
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
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF008080).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: const Color(0xFF008080), size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, 
                          style: TextStyle(
                              fontWeight: FontWeight.w800, 
                              fontSize: 16, 
                              letterSpacing: -0.2,
                              color: isDarkMode ? Colors.white : Colors.black87)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(subtitle, 
                              style: TextStyle(
                                  color: const Color(0xFF008080), 
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12)),
                          if (id.isNotEmpty) ...[
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Text('•', style: TextStyle(color: Colors.grey.shade400)),
                            ),
                            Text(id, 
                                style: TextStyle(
                                    color: isDarkMode ? Colors.white30 : Colors.grey.shade500, 
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12)),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.grey.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_forward_ios_rounded, 
                      size: 14, color: isDarkMode ? Colors.white24 : Colors.grey.shade400),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
