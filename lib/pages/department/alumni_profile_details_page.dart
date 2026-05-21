import 'package:flutter/material.dart';

class AlumniProfileDetailsPage extends StatelessWidget {
  final String name;
  final String imageUrl;

  const AlumniProfileDetailsPage({super.key, required this.name, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
        elevation: 1,
        shadowColor: isDarkMode ? Colors.black38 : Colors.grey.shade200,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Profile Details', style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: 24),
            _buildContactInfo(context),
            const SizedBox(height: 24),
            _buildAcademicDetails(context),
            const SizedBox(height: 24),
            _buildProfessionalExperience(context),
            const SizedBox(height: 24),
            _buildDepartmentNotes(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Center(
      child: Column(
        children: [
          CircleAvatar(radius: 50, backgroundImage: NetworkImage(imageUrl)),
          const SizedBox(height: 16),
          Text(name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
          const SizedBox(height: 4),
          Text('Software Engineer at TechFlow Solutions', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey, fontSize: 16)),
          const SizedBox(height: 4),
          Text('Class of 2020 • Software Engineering', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey, fontSize: 14)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.email_outlined, size: 18), label: const Text('Email'), style: _contactButtonStyle(context, true)),
              const SizedBox(width: 12),
               ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.call_outlined, size: 18), label: const Text('Call'), style: _contactButtonStyle(context, true)),
              const SizedBox(width: 12),
              OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.message_outlined, size: 18), label: const Text('Message'), style: _contactButtonStyle(context, false)),
            ],
          )
        ],
      ),
    );
  }
  ButtonStyle _contactButtonStyle(BuildContext context, bool isPrimary) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ElevatedButton.styleFrom(
      backgroundColor: isPrimary ? const Color(0xFF008080) : (isDarkMode ? Colors.transparent : Colors.white),
      foregroundColor: isPrimary ? Colors.white : const Color(0xFF008080),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: isPrimary ? null : const BorderSide(color: Color(0xFF008080)),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      minimumSize: const Size(0, 0),
    );
  }

  Widget _buildContactInfo(BuildContext context) {
    return _buildSectionCard(
      context: context,
      title: 'Contact Information',
      children: [
        _buildContactRow(context, Icons.email_outlined, 'aisha.khan@example.com', 'Primary Email'),
        _buildContactRow(context, Icons.phone_outlined, '+92 300 1234567', 'Mobile'),
        _buildContactRow(context, Icons.location_on_outlined, 'Islamabad, Pakistan', 'Current Location'),
         _buildContactRow(context, Icons.link_outlined, 'linkedin.com/in/aishakhan', 'LinkedIn'),
      ],
    );
  }

  Widget _buildAcademicDetails(BuildContext context) {
    return _buildSectionCard(
      context: context,
      title: 'Academic Details',
      children: [
        Row(
          children: [
            Expanded(child: _buildDetailItem(context, 'Degree', 'BS Software Engineering')),
            Expanded(child: _buildDetailItem(context, 'Batch', 'Fall 2016')),
          ],
        ),
         const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildDetailItem(context, 'Graduation Year', '2020')),
            Expanded(child: _buildDetailItem(context, 'Registration ID', 'R-16-SE-042')),
          ],
        ),
         const SizedBox(height: 16),
         Row(
          children: [
            Expanded(child: _buildDetailItem(context, 'CGPA', '3.82')),
            Expanded(child: _buildDetailItem(context, 'FYP Title', 'AI Based Traffic Control')),
          ],
        ),
      ],
    );
  }

    Widget _buildProfessionalExperience(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return _buildSectionCard(
      context: context,
      title: 'Professional Experience',
      children: [
        _buildExperienceRow(
          context: context,
          icon: Icons.work_outline, 
          title: 'Senior Software Engineer',
          subtitle: 'TechFlow Solutions • 2022 - Present',
        ),
         Divider(height: 24, thickness: 0.5, color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
         _buildExperienceRow(
          context: context,
          icon: Icons.history, 
          title: 'Junior Developer',
          subtitle: 'SoftSync Inc • 2020 - 2022',
        ),
      ],
    );
  }

  Widget _buildDepartmentNotes(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return _buildSectionCard(
      context: context,
      title: 'Department Notes',
      children: [
        Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Flexible(
                child: Text(
                  'Aisha has been an active participant in alumni mentoring programs...',
                  style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87, height: 1.5),
                ),
              ),
              TextButton(onPressed: () {}, child: const Text('Edit')),
            ],
          ),
          const SizedBox(height: 16),
           Align(
            alignment: Alignment.bottomRight,
            child: Text('Updated by Admin: John Doe  Oct 16, 2023', style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey, fontSize: 12)),
          )
      ],
    );
  }
  
  Widget _buildSectionCard({required BuildContext context, required String title, required List<Widget> children}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 1, 
      shadowColor: isDarkMode ? Colors.black38 : Colors.grey.withAlpha(30),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
            Divider(height: 24, thickness: 0.5, color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
            ...children,
          ],
        ),
      ),
    );
  }
  
  Widget _buildContactRow(BuildContext context, IconData icon, String value, String subtitle) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: const Color(0xFF008080)),
      title: Text(value, style: TextStyle(fontWeight: FontWeight.w500, color: isDarkMode ? Colors.white : Colors.black87)),
      subtitle: Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey)),
    );
  }

   Widget _buildDetailItem(BuildContext context, String title, String value) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.w500, fontSize: 14)),
      ],
    );
  }

  Widget _buildExperienceRow({required BuildContext context, required IconData icon, required String title, required String subtitle}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF008080).withAlpha(26), 
          borderRadius: BorderRadius.circular(8)
        ),
        child: Icon(icon, color: const Color(0xFF008080), size: 20),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
      subtitle: Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey)),
    );
  }
}
