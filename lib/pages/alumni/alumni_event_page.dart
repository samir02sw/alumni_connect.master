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
        title: const Text('Events', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.5)),
        centerTitle: true,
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
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.grey.shade100,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDarkMode ? 0.4 : 0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // High-End Icon Badge
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF008080).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(18),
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
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  height: 1.2,
                                  letterSpacing: -0.6,
                                  color: isDarkMode ? Colors.white : Colors.black87)),
                          const SizedBox(height: 10),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _buildMetadataChip(
                                  label: organizer.toUpperCase(),
                                  color: organizer == 'SSD' ? Colors.blue : Colors.purple,
                                  isDarkMode: isDarkMode,
                                ),
                                const SizedBox(width: 8),
                                _buildMetadataChip(
                                  label: date,
                                  icon: Icons.calendar_today_rounded,
                                  color: const Color(0xFF008080),
                                  isDarkMode: isDarkMode,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (description.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: isDarkMode ? Colors.white54 : Colors.grey.shade600,
                          height: 1.5,
                          fontSize: 13.5)),
                ],
              ],
            ),
          ),
          // Bottom Navigation-Style Action Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.white.withOpacity(0.02) : Colors.grey.shade50,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.location_on_rounded, 
                    color: Colors.grey.shade400, size: 16),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(location.isEmpty ? 'Main Campus' : location,
                      style: TextStyle(
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.5)),
                ),
                const SizedBox(width: 8),
                StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('events')
                      .doc(eventId)
                      .collection('registrations')
                      .doc(currentUid)
                      .snapshots(),
                  builder: (context, regSnap) {
                    final isRegistered = regSnap.data?.exists ?? false;

                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: isRegistered 
                        ? _buildStatusChip(isDarkMode)
                        : _buildJoinBtn(eventId),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetadataChip({required String label, IconData? icon, required Color color, required bool isDarkMode}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(label,
              style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                  fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildStatusChip(bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF008080).withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF008080).withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_rounded, color: Colors.teal.shade400, size: 16),
          const SizedBox(width: 6),
          const Text('GOING', 
              style: TextStyle(
                  color: Color(0xFF008080), 
                  fontWeight: FontWeight.w900, 
                  fontSize: 11.5,
                  letterSpacing: 0.5)),
        ],
      ),
    );
  }

  Widget _buildJoinBtn(String eventId) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFF008080), Color(0xFF00BFB2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF008080).withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () => _registerForEvent(eventId),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(100, 42),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: const Text('JOIN', 
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 0.5)),
      ),
    );
  }
}
