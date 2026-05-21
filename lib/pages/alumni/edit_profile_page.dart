import 'dart:io';

import 'package:alumni_connect/pages/alumni/alumni_event_page.dart';
import 'package:alumni_connect/pages/alumni/document_request_page.dart';
import 'package:alumni_connect/pages/alumni/experiences_page.dart';
import 'package:alumni_connect/widgets/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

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
    try {
      final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        final croppedFile = await ImageCropper().cropImage(
          sourcePath: pickedFile.path,
          uiSettings: [
            AndroidUiSettings(
              toolbarTitle: 'Crop Image',
              toolbarColor: const Color(0xFF008080),
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false,
            ),
            IOSUiSettings(
              title: 'Crop Image',
            ),
            WebUiSettings(
              context: context,
              presentStyle: WebPresentStyle.page,
            ),
          ],
        );
        
        if (croppedFile != null) {
          setState(() {
            _imagePath = croppedFile.path;
          });
        }
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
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
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Edit Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: isDarkMode ? const Color(0xFF161B22) : Colors.grey[200],
                  backgroundImage: _imagePath != null 
                      ? (kIsWeb ? NetworkImage(_imagePath!) : FileImage(File(_imagePath!))) as ImageProvider
                      : null,
                  child: _imagePath == null
                      ? Icon(
                          Icons.camera_alt_outlined,
                          color: isDarkMode ? Colors.white54 : Colors.grey,
                          size: 40,
                        )
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 32),
            _buildTextField(context, label: 'Name', hint: 'Dr. Arslan Khan', controller: _nameController),
            _buildTextField(context, label: 'Class of', hint: '2015', controller: _classController),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Education'),
            _buildTextField(context, label: 'Degree', hint: 'e.g. PhD Computer Science', controller: _degreeController),
            _buildTextField(context, label: 'Institution', hint: 'e.g. Riphah International University', controller: _institutionController),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Work Experience'),
            _buildTextField(context, label: 'Job Title', hint: 'e.g. Senior Lecturer', controller: _jobTitleController),
            _buildTextField(context, label: 'Company', hint: 'e.g. University of Manchester', controller: _companyController),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Contact Information'),
            _buildTextField(context, label: 'Email', hint: 'e.g. arslan.khan@email.com', controller: _emailController),
            _buildTextField(context, label: 'Phone', hint: 'e.g. +92 300 1234567', controller: _phoneController),
            const SizedBox(height: 32),
            ElevatedButton(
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
              child: const Text('Save Changes', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                side: BorderSide(color: isDarkMode ? Colors.white24 : Colors.grey.shade300),
              ),
              child: Text('Cancel', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
    );
  }

  Widget _buildTextField(BuildContext context, {required String label, required String hint, TextEditingController? controller}) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.black54)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            style: TextStyle(color: theme.textTheme.bodyLarge?.color),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: isDark ? const Color(0xFF161B22) : const Color(0xFFF5F5F5),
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
        ],
      ),
    );
  }
}
