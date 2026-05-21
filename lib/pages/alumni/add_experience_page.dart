import 'dart:io';

import 'alumni_event_page.dart';
import 'document_request_page.dart';
import 'profile_page.dart';
import 'package:alumni_connect/widgets/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class AddExperiencePage extends StatefulWidget {
  const AddExperiencePage({super.key});

  @override
  State<AddExperiencePage> createState() => _AddExperiencePageState();
}

class _AddExperiencePageState extends State<AddExperiencePage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final List<String> _selectedImages = [];
  final int _selectedIndex = 2;

  void _onItemTapped(int index) {
    if (index == _selectedIndex) {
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
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProfilePage()),
        );
        break;
    }
  }

  Future<void> _pickImage() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Image picking is temporarily disabled to ensure build stability for defense.')),
    );
  }

  void _submitExperience() {
    if (_titleController.text.trim().isEmpty || _descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a title and description.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final Map<String, String?> newExperience = {
      'author': 'New User', // Placeholder for the current user
      'classInfo': 'Class of 2023', // Placeholder
      'timeAgo': 'Just now',
      'avatarUrl': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
      'title': _titleController.text,
      'content': _descriptionController.text,
      'imageUrl': _selectedImages.isNotEmpty ? _selectedImages.first : null,
      'likes': '0',
      'comments': '0',
    };
    Navigator.of(context).pop(newExperience);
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
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: isDarkMode ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('New Experience', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.5)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(context, 'Post Details', Icons.edit_note_rounded),
            const SizedBox(height: 16),
            _buildInputField(
              context, 
              label: 'Experience Title', 
              hint: 'e.g., Senior Developer at Google', 
              controller: _titleController
            ),
            const SizedBox(height: 20),
            _buildInputField(
              context, 
              label: 'Story / Description', 
              hint: 'Share your achievements, learnings, or insights...', 
              controller: _descriptionController,
              maxLines: 6
            ),
            const SizedBox(height: 32),
            _buildSectionHeader(context, 'Media & Attachments', Icons.collections_rounded),
            const SizedBox(height: 16),
            _buildMediaUpload(context),
            const SizedBox(height: 16),
            if (_selectedImages.isNotEmpty) _buildMediaGrid(context),
            const SizedBox(height: 40),
            _buildSubmitButton(context),
          ],
        ),
      ),
      bottomNavigationBar: MyBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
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

  Widget _buildInputField(BuildContext context, {required String label, required String hint, required TextEditingController controller, int maxLines = 1}) {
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
          maxLines: maxLines,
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
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          ),
        ),
      ],
    );
  }

  Widget _buildMediaUpload(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF161B22) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDarkMode ? Colors.white10 : Colors.grey.shade200,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF008080).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.cloud_upload_outlined, color: Color(0xFF008080), size: 32),
            ),
            const SizedBox(height: 16),
            Text('Upload Photos', 
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: isDarkMode ? Colors.white : Colors.black87)),
            const SizedBox(height: 8),
            Text('Supported formats: JPG, PNG', 
                style: TextStyle(fontSize: 12, color: isDarkMode ? Colors.white38 : Colors.grey.shade500)),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: _selectedImages.length,
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: kIsWeb 
                ? Image.network(_selectedImages[index], fit: BoxFit.cover) 
                : Image.file(File(_selectedImages[index]), fit: BoxFit.cover),
          );
        },
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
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
        onPressed: _submitExperience,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF008080),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: const Text('Publish Experience', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
      ),
    );
  }
}
