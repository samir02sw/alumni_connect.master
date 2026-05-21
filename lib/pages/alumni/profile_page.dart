import 'dart:io';

import 'alumni_event_page.dart';
import 'document_request_page.dart';
import 'edit_profile_page.dart';
import 'experiences_page.dart';
import 'settings_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:alumni_connect/widgets/bottom_navigation_bar.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 3;
  String _name = 'Dr. Ahmed Khan';
  String _class = '2015';
  String? _imagePath;
  String _degree = 'BS Computer Science';
  String _institution = 'Riphah International University';
  String _jobTitle = 'Senior Software Engineer';
  String _company = 'Tech Solutions Inc.';
  String _email = 'ahmed.khan@email.com';
  String _phone = '+92 300 1234567';

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;

    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AlumniEventPage()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DocumentRequestPage()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ExperiencesPage()),
        );
        break;
      case 3:
        // Already on this page
        break;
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
        title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.settings, color: isDarkMode ? Colors.white : Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsPage(
                    currentProfileData: {
                      'name': _name,
                      'class': _class,
                      'degree': _degree,
                      'institution': _institution,
                      'jobTitle': _jobTitle,
                      'company': _company,
                      'email': _email,
                      'phone': _phone,
                      'imagePath': _imagePath,
                    },
                    onProfileUpdated: (updatedData) {
                      setState(() {
                        _name = updatedData['name'] ?? _name;
                        _class = updatedData['class'] ?? _class;
                        _degree = updatedData['degree'] ?? _degree;
                        _institution = updatedData['institution'] ?? _institution;
                        _jobTitle = updatedData['jobTitle'] ?? _jobTitle;
                        _company = updatedData['company'] ?? _company;
                        _email = updatedData['email'] ?? _email;
                        _phone = updatedData['phone'] ?? _phone;
                        if (updatedData.containsKey('imagePath')) {
                          _imagePath = updatedData['imagePath'];
                        }
                      });
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildProfileHeader(isDarkMode),
            const SizedBox(height: 32),
            _buildInfoCard(
              context,
              icon: Icons.school_outlined,
              title: 'Education',
              children: [
                _buildInfoRow(context, _degree, _institution),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              context,
              icon: Icons.work_outline_outlined,
              title: 'Work Experience',
              children: [
                _buildInfoRow(context, _company, _jobTitle),
              ],
            ),
            const SizedBox(height: 16),
            _buildInfoCard(
              context,
              icon: Icons.contact_mail_outlined,
              title: 'Contact Info',
              children: [
                _buildContactRow(context, Icons.email_outlined, _email),
                const SizedBox(height: 8),
                _buildContactRow(context, Icons.phone_outlined, _phone),
              ],
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => EditProfilePage(
                    initialName: _name,
                    initialClass: _class,
                    initialDegree: _degree,
                    initialInstitution: _institution,
                    initialJobTitle: _jobTitle,
                    initialCompany: _company,
                    initialEmail: _email,
                    initialPhone: _phone,
                    initialImagePath: _imagePath,
                  )),
                );

                if (result != null) {
                  setState(() {
                    _name = result['name'];
                    _class = result['class'];
                    _degree = result['degree'];
                    _institution = result['institution'];
                    _jobTitle = result['jobTitle'];
                    _company = result['company'];
                    _email = result['email'];
                    _phone = result['phone'];
                    _imagePath = result['imagePath'];
                  });
                }
              },
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: const Text('Edit Profile'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.white,
                elevation: 8,
                shadowColor: theme.colorScheme.primary.withOpacity(0.4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: MyBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }

  Widget _buildProfileHeader(bool isDarkMode) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF008080), width: 2),
          ),
          child: CircleAvatar(
            radius: 50,
            backgroundImage: _imagePath != null 
                ? (kIsWeb ? NetworkImage(_imagePath!) : FileImage(File(_imagePath!))) as ImageProvider
                : const NetworkImage('https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200'),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _name,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Chip(
              label: const Text('ALUMNI', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
              backgroundColor: const Color(0xFF008080),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            ),
            const SizedBox(width: 8),
            Chip(
              label: Text('CLASS OF $_class', style: TextStyle(color: isDarkMode ? Colors.black87 : Colors.black54, fontWeight: FontWeight.bold, fontSize: 10)),
              backgroundColor: Colors.yellow[700],
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          _jobTitle,
          style: TextStyle(fontSize: 16, color: isDarkMode ? Colors.white70 : Colors.black54),
        ),
      ],
    );
  }

  Widget _buildInfoCard(BuildContext context, {required IconData icon, required String title, required List<Widget> children}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);
    return Container(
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
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF008080), size: 20),
                const SizedBox(width: 8),
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDarkMode ? Colors.white : Colors.black87)),
              ],
            ),
            Divider(height: 24, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String title, String subtitle) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDarkMode ? Colors.white : Colors.black87)),
        const SizedBox(height: 4),
        Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildContactRow(BuildContext context, IconData icon, String text) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.black26 : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: isDarkMode ? Colors.white54 : Colors.grey, size: 20),
          const SizedBox(width: 12),
          Text(text, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87, fontSize: 14)),
        ],
      ),
    );
  }
}
