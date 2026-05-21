import 'dart:io';

import 'package:alumni_connect/pages/alumni/alumni_event_page.dart';
import 'package:alumni_connect/pages/alumni/document_request_page.dart';
import 'package:alumni_connect/pages/alumni/experiences_page.dart';
import 'package:alumni_connect/widgets/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class EditProfilePage extends StatefulWidget {
  final String initialName;
  final String initialClass;
  final String initialDegree;
  final String initialInstitution;
  final String initialJobTitle;
  final String initialCompany;
  final String initialEmail;
  final String initialPhone;
  final String? initialImagePath;

  const EditProfilePage({
    super.key,
    this.initialName = '',
    this.initialClass = '',
    this.initialDegree = '',
    this.initialInstitution = '',
    this.initialJobTitle = '',
    this.initialCompany = '',
    this.initialEmail = '',
    this.initialPhone = '',
    this.initialImagePath,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final int _selectedIndex = 3;
  late TextEditingController _nameController;
  late TextEditingController _classController;
  late TextEditingController _degreeController;
  late TextEditingController _institutionController;
  late TextEditingController _jobTitleController;
  late TextEditingController _companyController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _classController = TextEditingController(text: widget.initialClass);
    _degreeController = TextEditingController(text: widget.initialDegree);
    _institutionController = TextEditingController(text: widget.initialInstitution);
    _jobTitleController = TextEditingController(text: widget.initialJobTitle);
    _companyController = TextEditingController(text: widget.initialCompany);
    _emailController = TextEditingController(text: widget.initialEmail);
    _phoneController = TextEditingController(text: widget.initialPhone);
    _imagePath = widget.initialImagePath;
  }

  Future<void> _pickImage() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Image picking is temporarily disabled to ensure build stability for defense.')),
    );
  }

  void _onItemTapped(int index) {
    if (_selectedIndex == index) {
      Navigator.of(context).pop();
      return;
    }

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
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _classController.dispose();
    _degreeController.dispose();
    _institutionController.dispose();
    _jobTitleController.dispose();
    _companyController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.close_rounded, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Edit Profile', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.5)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF008080), Color(0xFF00BFB2)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 54,
                      backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: isDarkMode ? const Color(0xFF161B22) : Colors.grey[100],
                        backgroundImage: _imagePath != null 
                            ? (kIsWeb ? NetworkImage(_imagePath!) : FileImage(File(_imagePath!))) as ImageProvider
                            : null,
                        child: _imagePath == null
                            ? Icon(Icons.person_rounded, color: isDarkMode ? Colors.white24 : Colors.grey.shade300, size: 50)
                            : null,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFF008080),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            _buildSectionHeader(context, 'Basic Information', Icons.person_outline_rounded),
            const SizedBox(height: 16),
            _buildModernField(context, label: 'Full Name', hint: 'Dr. Ahmed Khan', controller: _nameController),
            const SizedBox(height: 16),
            _buildModernField(context, label: 'Class Year', hint: '2015', controller: _classController),
            
            const SizedBox(height: 32),
            _buildSectionHeader(context, 'Education', Icons.school_outlined),
            const SizedBox(height: 16),
            _buildModernField(context, label: 'Degree Name', hint: 'PhD Computer Science', controller: _degreeController),
            const SizedBox(height: 16),
            _buildModernField(context, label: 'Institution', hint: 'Riphah International University', controller: _institutionController),
            
            const SizedBox(height: 32),
            _buildSectionHeader(context, 'Work Experience', Icons.work_outline_rounded),
            const SizedBox(height: 16),
            _buildModernField(context, label: 'Job Title', hint: 'Senior Lecturer', controller: _jobTitleController),
            const SizedBox(height: 16),
            _buildModernField(context, label: 'Company', hint: 'University of Manchester', controller: _companyController),
            
            const SizedBox(height: 32),
            _buildSectionHeader(context, 'Contact Details', Icons.alternate_email_rounded),
            const SizedBox(height: 16),
            _buildModernField(context, label: 'Email Address', hint: 'arslan.khan@email.com', controller: _emailController),
            const SizedBox(height: 16),
            _buildModernField(context, label: 'Phone Number', hint: '+92 300 1234567', controller: _phoneController),
            
            const SizedBox(height: 48),
            _buildSaveButton(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF008080).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF008080), size: 18),
        ),
        const SizedBox(width: 12),
        Text(title, 
            style: TextStyle(
                fontSize: 16, 
                fontWeight: FontWeight.w800, 
                color: isDarkMode ? Colors.white : Colors.black87)),
      ],
    );
  }

  Widget _buildModernField(BuildContext context, {required String label, required String hint, required TextEditingController controller}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isDarkMode ? Colors.white60 : Colors.grey.shade700)),
        ),
        TextField(
          controller: controller,
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87, fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: isDarkMode ? Colors.white24 : Colors.grey.shade400, fontSize: 14),
            filled: true,
            fillColor: isDarkMode ? const Color(0xFF161B22) : Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: const BorderSide(color: Color(0xFF008080), width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF008080).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).pop({
            'name': _nameController.text.isNotEmpty ? _nameController.text : widget.initialName,
            'class': _classController.text.isNotEmpty ? _classController.text : widget.initialClass,
            'degree': _degreeController.text.isNotEmpty ? _degreeController.text : widget.initialDegree,
            'institution': _institutionController.text.isNotEmpty ? _institutionController.text : widget.initialInstitution,
            'jobTitle': _jobTitleController.text.isNotEmpty ? _jobTitleController.text : widget.initialJobTitle,
            'company': _companyController.text.isNotEmpty ? _companyController.text : widget.initialCompany,
            'email': _emailController.text.isNotEmpty ? _emailController.text : widget.initialEmail,
            'phone': _phoneController.text.isNotEmpty ? _phoneController.text : widget.initialPhone,
            'imagePath': _imagePath,
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF008080),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: const Text('Save Changes', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
      ),
    );
  }
}
