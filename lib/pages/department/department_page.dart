import 'alumni_contacts_page.dart';
import 'communication_page.dart';
import 'create_event_page.dart';
import 'department_settings_page.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/database_service.dart';

class DepartmentPage extends StatefulWidget {
  const DepartmentPage({super.key});

  @override
  State<DepartmentPage> createState() => _DepartmentPageState();
}

class _DepartmentPageState extends State<DepartmentPage> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const DashboardView(),
      const AlumniContactsPage(),
      CreateEventPage(onEventPublished: () => _onItemTapped(0)),
      const CommunicationPage(),
      const DepartmentSettingsPage(),
    ];
  }

  final List<String> _pageTitles = [
    'Dashboard',
    'Alumni Contacts',
    'Create Event',
    'Communication',
    'Settings',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
        elevation: 0,
        leading: _selectedIndex != 0
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
                onPressed: () => _onItemTapped(0),
              )
            : IconButton(
                icon: Icon(Icons.menu, color: isDarkMode ? Colors.white : Colors.black),
                onPressed: () {},
              ),
        title: Text(_pageTitles[_selectedIndex],
            style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black)),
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
        selectedItemColor: const Color(0xFF008080),
        unselectedItemColor: Colors.grey,
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'DASHBOARD'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'ALUMNI'),
          BottomNavigationBarItem(icon: Icon(Icons.event_outlined), label: 'EVENTS'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'COMMUNICATION'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'SETTINGS'),
        ],
      ),
    );
  }
}

// --- Dashboard View Widget ---
class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Department Overview',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black87)),
          const SizedBox(height: 16),
          StreamBuilder<QuerySnapshot>(
            stream: DatabaseService.instance.alumniUsersStream(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildOverviewCard(context, 'Active Alumni', '...');
              }
              if (snapshot.hasError) {
                return _buildOverviewCard(context, 'Active Alumni', 'Error');
              }
              final count = snapshot.data?.docs.length ?? 0;
              return _buildOverviewCard(context, 'Active Alumni', count.toString());
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildOverviewCard(context, 'Upcoming Events', '3')),
              const SizedBox(width: 16),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('transcript_requests')
                    .where('status', isEqualTo: 'Pending')
                    .snapshots(),
                builder: (context, snapshot) {
                  final count = snapshot.data?.docs.length.toString() ?? '...';
                  return Expanded(child: _buildOverviewCard(context, 'Pending Requests', count));
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Recent Alumni Activities',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black87)),
          const SizedBox(height: 16),
          StreamBuilder<QuerySnapshot>(
            stream: DatabaseService.instance.alumniUsersStream(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Error loading alumni',
                    style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87),
                  ),
                );
              }
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Center(
                  child: Text(
                    'No alumni found',
                    style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey),
                  ),
                );
              }
              final alumni = snapshot.data!.docs.take(3).toList();
              return Column(
                children: alumni.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final name = data['name']?.toString() ?? 'Unknown';
                  final sapId = data['sap id']?.toString() ?? 'N/A';
                  return _buildAlumniTile(context, name, sapId, 'https://i.imgur.com/8Km9tMy.jpg');
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 24),
          Text('Upcoming Department Events',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black87)),
          const SizedBox(height: 16),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('events')
                .orderBy('createdAt', descending: true)
                .limit(5)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error loading events: ${snapshot.error}'));
              }
              final docs = snapshot.data?.docs ?? [];
              if (docs.isEmpty) {
                return Center(child: Text('No upcoming events.', style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey)));
              }
              return Column(
                children: docs.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final title = data['title']?.toString() ?? 'Untitled Event';
                  final description = data['description']?.toString() ?? 'No description';
                  return _buildEventTile(context, title, description);
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewCard(BuildContext context, String title, String count) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
      ),
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey[600], fontSize: 14)),
            const SizedBox(height: 8),
            Text(count,
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : Colors.black87)),
          ],
        ),
      ),
    );
  }

  Widget _buildAlumniActivityList(BuildContext context) {
    return Column(
      children: [
        _buildAlumniTile(context, 'Dr. Aisha Khan', 'Class of 2018', 'https://i.imgur.com/8Km9tMy.jpg'),
        _buildAlumniTile(context, 'Mr. Hassan Ali', 'Class of 2019', 'https://i.imgur.com/tLwTrE6.jpg'),
        _buildAlumniTile(context, 'Ms. Fatima Zahra', 'Class of 2020', 'https://i.imgur.com/O1zZJ4B.png'),
      ],
    );
  }

  Widget _buildAlumniTile(BuildContext context, String name, String classOf, String imageUrl) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: CircleAvatar(radius: 25, backgroundImage: NetworkImage(imageUrl)),
      title: Text(name.toString(), style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
      subtitle: Text(classOf.toString(), style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey[600])),
      contentPadding: const EdgeInsets.only(bottom: 12),
    );
  }

  Widget _buildUpcomingEventsList(BuildContext context) {
    return Column(
      children: [
        _buildEventTile(context, 'Alumni Meetup', 'Networking Event'),
        _buildEventTile(context, 'Industry Connect', 'Career Fair'),
        _buildEventTile(context, 'Skill Enhancement', 'Workshop'),
      ],
    );
  }

  Widget _buildEventTile(BuildContext context, String title, String subtitle) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
      ),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF008080).withAlpha(isDarkMode ? 40 : 20),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.calendar_today, color: Color(0xFF008080)),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
        subtitle: Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey[600])),
        contentPadding: const EdgeInsets.all(12),
      ),
    );
  }
}
