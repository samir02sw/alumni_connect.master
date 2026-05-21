import 'package:alumni_connect/pages/alumni/alumni_event_page.dart';
import 'package:alumni_connect/pages/alumni/experiences_page.dart';
import 'package:alumni_connect/pages/alumni/profile_page.dart';
import 'package:alumni_connect/pages/alumni/request_confirmation_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:alumni_connect/widgets/bottom_navigation_bar.dart';
import 'package:flutter/services.dart';

class DocumentRequestPage extends StatefulWidget {
  const DocumentRequestPage({super.key});

  @override
  State<DocumentRequestPage> createState() => _DocumentRequestPageState();
}

class _DocumentRequestPageState extends State<DocumentRequestPage> {
  final _formKey = GlobalKey<FormState>();
  String _selectedDocumentType = 'Transcript';
  final _fullNameController = TextEditingController();
  final _registrationNoController = TextEditingController();
  bool _isSubmitting = false;

  int _selectedIndex = 1;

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
        // Already on this page
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ExperiencesPage()),
        );
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProfilePage()),
        );
        break;
    }
  }

  Future<void> _submitRequest() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSubmitting = true);

    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) throw Exception('Not signed in');

      // Fetch user profile from Firestore for sapId
      final userSnap = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .get();
      final userData = userSnap.data() ?? {};

      await FirebaseFirestore.instance.collection('transcript_requests').add({
        'alumniId': currentUser.uid,
        'alumniName': _fullNameController.text.trim(),
        'sapId': userData['sap id']?.toString() ?? _registrationNoController.text.trim(),
        'sap id': userData['sap id']?.toString() ?? _registrationNoController.text.trim(), // Included as requested
        'documentType': _selectedDocumentType,
        'registrationNo': _registrationNoController.text.trim(),
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      // Navigate to confirmation page
      final requestData = {
        'documentType': _selectedDocumentType,
        'fullName': _fullNameController.text,
        'registrationNo': _registrationNoController.text,
      };
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RequestConfirmationPage(requestData: requestData),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to submit request: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Documents', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildForm(context),
            const SizedBox(height: 32),
            _buildRequestHistory(context),
          ],
        ),
      ),
      bottomNavigationBar: MyBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Document Type', style: TextStyle(fontSize: 14, color: isDarkMode ? Colors.white70 : Colors.black54)),
          const SizedBox(height: 8),
          _buildDropdown(context),
          const SizedBox(height: 16),
          Text('Full Name', style: TextStyle(fontSize: 14, color: isDarkMode ? Colors.white70 : Colors.black54)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _fullNameController,
            style: TextStyle(color: theme.textTheme.bodyLarge?.color),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
            ],
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.person_outline, color: isDarkMode ? Colors.white54 : Colors.black54),
              hintText: 'Enter your full name',
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: isDarkMode ? const Color(0xFF161B22) : const Color(0xFFF5F5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: BorderSide(color: theme.colorScheme.primary.withOpacity(0.5), width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: Colors.redAccent, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: Colors.redAccent, width: 2),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your full name';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          Text('Registration No', style: TextStyle(fontSize: 14, color: isDarkMode ? Colors.white70 : Colors.black54)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _registrationNoController,
            style: TextStyle(color: theme.textTheme.bodyLarge?.color),
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.description_outlined, color: isDarkMode ? Colors.white54 : Colors.black54),
              hintText: 'Enter your registration number',
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: isDarkMode ? const Color(0xFF161B22) : const Color(0xFFF5F5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: BorderSide(color: theme.colorScheme.primary.withOpacity(0.5), width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: Colors.redAccent, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: Colors.redAccent, width: 2),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your registration number';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          Text('Reason for Request', style: TextStyle(fontSize: 14, color: isDarkMode ? Colors.white70 : Colors.black54)),
          const SizedBox(height: 8),
          TextFormField(
            maxLines: 3,
            style: TextStyle(color: theme.textTheme.bodyLarge?.color),
            decoration: InputDecoration(
              hintText: 'Enter a reason for your request',
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: isDarkMode ? const Color(0xFF161B22) : const Color(0xFFF5F5F5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: const BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.0),
                borderSide: BorderSide(color: theme.colorScheme.primary.withOpacity(0.5), width: 2),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _submitRequest,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.white,
                elevation: 8,
                shadowColor: theme.colorScheme.primary.withAlpha(102),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: _isSubmitting
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Submit Request', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDarkMode ? Colors.white10 : Colors.transparent),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedDocumentType,
          isExpanded: true,
          dropdownColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
          items: <String>['Transcript', 'Degree', 'Other']
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87)),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _selectedDocumentType = newValue!;
            });
          },
          icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF008080)),
        ),
      ),
    );
  }

  Widget _buildRequestHistory(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final currentUser = FirebaseAuth.instance.currentUser;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Request History', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
        const SizedBox(height: 16),
        if (currentUser != null)
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('transcript_requests')
                .where('alumniId', isEqualTo: currentUser.uid)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator()));
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54)));
              }
              final docs = snapshot.data?.docs ?? [];
              if (docs.isEmpty) {
                return Center(child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('No previous requests.', style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey)),
                ));
              }
              return Column(
                children: docs.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  final docType = data['documentType']?.toString() ?? 'Document';
                  final status = data['status']?.toString() ?? 'Pending';
                  final createdAt = data['createdAt'];
                  String dateStr = '';
                  if (createdAt is Timestamp) {
                    final dt = createdAt.toDate();
                    dateStr = 'Requested on: ${dt.day}/${dt.month}/${dt.year}';
                  }
                  final isCompleted = status.toUpperCase() == 'COMPLETED';
                  return _buildHistoryCard(
                    context,
                    '$docType Request',
                    dateStr,
                    status.toUpperCase(),
                    isCompleted ? const Color(0xFFE0F2F1).withAlpha(40) : const Color(0xFFE3F2FD).withAlpha(40),
                    isCompleted ? const Color(0xFF008080) : const Color(0xFF1565C0),
                  );
                }).toList(),
              );
            },
          ),
      ],
    );
  }

  Widget _buildHistoryCard(BuildContext context, String title, String subtitle, String status, Color statusBgColor, Color statusTextColor) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDarkMode ? Colors.white : Colors.black87)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54, fontSize: 14)),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusBgColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(status, style: TextStyle(color: statusTextColor, fontWeight: FontWeight.bold, fontSize: 12)),
            )
          ],
        ),
      ),
    );
  }
}
