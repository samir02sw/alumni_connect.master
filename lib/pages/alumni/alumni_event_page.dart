import 'package:alumni_connect/pages/alumni/document_request_page.dart';
import 'package:alumni_connect/pages/alumni/event_registration_page.dart';
import 'package:alumni_connect/pages/alumni/experiences_page.dart';
import 'package:alumni_connect/pages/alumni/profile_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:alumni_connect/widgets/bottom_navigation_bar.dart';
import 'package:intl/intl.dart';

class AlumniEventPage extends StatefulWidget {
  const AlumniEventPage({super.key});

  @override
  State<AlumniEventPage> createState() => _AlumniEventPageState();
}

class _AlumniEventPageState extends State<AlumniEventPage> {
  final int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;

    Widget nextStep;
    switch (index) {
      case 1:
        nextStep = const DocumentRequestPage();
        break;
      case 2:
        nextStep = const ExperiencesPage();
        break;
      case 3:
        nextStep = const ProfilePage();
        break;
      default:
        return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => nextStep,
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            child,
      ),
      (route) => false,
    );
  }

  /// Register the current user for an event by writing to the registrations sub-collection.
  Future<void> _registerForEvent(String eventId) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    try {
      // Fetch user details from Firestore
      final userSnap = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .get();
      final userData = userSnap.data() ?? {};

      await FirebaseFirestore.instance
          .collection('events')
          .doc(eventId)
          .collection('registrations')
          .doc(currentUser.uid)
          .set({
        'uid': currentUser.uid,
        'name': userData['name']?.toString() ?? currentUser.displayName ?? '',
        'email': userData['email']?.toString() ?? currentUser.email ?? '',
        'registeredAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Successfully registered for the event!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Registration failed: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Events', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none,
                color: isDarkMode ? Colors.white : Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('events')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error loading events:\n${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54)),
                ],
              ),
            );
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.event_busy, size: 64, color: isDarkMode ? Colors.white24 : Colors.grey.shade300),
                  const SizedBox(height: 16),
                  Text('No events published yet.',
                      style: TextStyle(fontSize: 16, color: isDarkMode ? Colors.white38 : Colors.grey)),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16.0),
            itemCount: docs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;
              final eventId = doc.id;

              final title = data['title']?.toString() ?? 'Untitled Event';
              final description = data['description']?.toString() ?? '';
              final location = data['location']?.toString() ?? '';
              final organizer = data['organizer']?.toString() ?? '';

              // Parse date safely
              String dateLabel = '';
              if (data['date'] is Timestamp) {
                final dt = (data['date'] as Timestamp).toDate();
                dateLabel = DateFormat('MMM dd').format(dt).toUpperCase();
              } else {
                dateLabel = data['date']?.toString() ?? '';
              }

              // Pick an icon based on organizer
              IconData eventIcon = organizer == 'SSD' ? Icons.school : Icons.business;

              return _buildLiveEventCard(
                context,
                eventId: eventId,
                title: title,
                description: description,
                date: dateLabel,
                organizer: organizer,
                location: location,
                icon: eventIcon,
              );
            },
          );
        },
      ),
      bottomNavigationBar: MyBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }

  /// Builds a single event card with a real-time registration check.
  Widget _buildLiveEventCard(
    BuildContext context, {
    required String eventId,
    required String title,
    required String description,
    required String date,
    required String organizer,
    required String location,
    required IconData icon,
  }) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final currentUid = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withAlpha(13),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: isDarkMode ? const Color(0xFF0D1117) : const Color(0xFFF0F2F5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: const Color(0xFF008080), size: 30),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: isDarkMode ? Colors.white : Colors.black)),
                      const SizedBox(height: 4),
                      Text('By $organizer',
                          style: TextStyle(
                              color: isDarkMode ? Colors.white38 : Colors.grey,
                              fontSize: 12)),
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: isDarkMode ? Colors.white54 : Colors.grey.shade600,
                                fontSize: 12)),
                      ],
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isDarkMode ? const Color(0xFF0D1117) : const Color(0xFFF0F2F5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(date,
                      style: const TextStyle(
                          color: Color(0xFF008080),
                          fontWeight: FontWeight.bold,
                          fontSize: 10)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      if (location.isNotEmpty) ...[
                        const Icon(Icons.location_on_outlined, color: Colors.grey, size: 16),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(location,
                              style: TextStyle(
                                  color: isDarkMode ? Colors.white38 : Colors.grey,
                                  fontSize: 12),
                              overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ],
                  ),
                ),
                // Real-time check: is the current user registered?
                StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('events')
                      .doc(eventId)
                      .collection('registrations')
                      .doc(currentUid)
                      .snapshots(),
                  builder: (context, regSnap) {
                    final isRegistered = regSnap.data?.exists ?? false;

                    return SizedBox(
                      height: 36,
                      child: ElevatedButton(
                        onPressed: isRegistered ? null : () => _registerForEvent(eventId),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isRegistered
                              ? (isDarkMode ? Colors.white10 : Colors.white)
                              : const Color(0xFF008080),
                          foregroundColor: isRegistered
                              ? (isDarkMode ? Colors.white70 : Colors.black)
                              : Colors.white,
                          elevation: 0,
                          minimumSize: const Size(0, 36),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: isRegistered
                                ? BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade300)
                                : BorderSide.none,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isRegistered)
                              const Icon(Icons.check_circle, color: Color(0xFF008080), size: 16),
                            if (isRegistered)
                              const SizedBox(width: 4),
                            Text(isRegistered ? 'Registered' : 'Register'),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
