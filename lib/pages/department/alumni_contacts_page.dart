import 'alumni_profile_details_page.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AlumniContactsPage extends StatefulWidget {
  const AlumniContactsPage({super.key});

  @override
  State<AlumniContactsPage> createState() => _AlumniContactsPageState();
}

class _AlumniContactsPageState extends State<AlumniContactsPage> {
  String? _selectedDepartment = 'Department';
  String? _selectedBatch = 'Batch';
  String? _selectedGraduationYear = 'Graduation Year';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          const SizedBox(height: 16),
          _buildSearchBar(context),
          const SizedBox(height: 16),
          _buildFilterChips(context),
          const SizedBox(height: 16),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('users').where('role', isEqualTo: 'alumni').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error loading alumni',
                      style: TextStyle(color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black87),
                    ),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Text('No alumni registered yet.'),
                  );
                }

                final alumni = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: alumni.length,
                  itemBuilder: (context, index) {
                    final data = alumni[index].data() as Map<String, dynamic>;
                    final name = data['name']?.toString() ?? 'Unknown';
                    final email = data['email']?.toString() ?? '';
                    final sapId = data['sap id']?.toString() ?? 'N/A';
                    final department = sapId.isNotEmpty ? 'SAP: $sapId' : email;

                    return _buildAlumniTile(
                      context,
                      name,
                      department,
                      'https://i.imgur.com/8Km9tMy.jpg',
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

   Widget _buildSearchBar(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return TextField(
      style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87),
      decoration: InputDecoration(
        hintText: 'Search alumni',
        hintStyle: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey.shade500, fontSize: 14),
        prefixIcon: Icon(Icons.search, color: isDarkMode ? Colors.white54 : Colors.grey.shade400, size: 22),
        filled: true,
        fillColor: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: isDarkMode ? BorderSide(color: Colors.white10) : BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: isDarkMode ? BorderSide(color: Colors.white10) : BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildDropdownFilter(
            context: context,
            value: _selectedDepartment,
            items: ['Department', 'Computer Science', 'Software Engineering', 'Electrical Engineering', 'Mechanical Engineering', 'Civil Engineering'],
            onChanged: (newValue) {
              setState(() {
                _selectedDepartment = newValue;
              });
            },
          ),
          const SizedBox(width: 8),
          _buildDropdownFilter(
            context: context,
            value: _selectedBatch,
            items: ['Batch', '2023', '2022', '2021', '2020'],
            onChanged: (newValue) {
              setState(() {
                _selectedBatch = newValue;
              });
            },
          ),
          const SizedBox(width: 8),
          _buildDropdownFilter(
            context: context,
            value: _selectedGraduationYear,
            items: ['Graduation Year', '2023', '2022', '2021', '2020'],
            onChanged: (newValue) {
              setState(() {
                _selectedGraduationYear = newValue;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownFilter({
    required BuildContext context,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade200)
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isDense: true,
          dropdownColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87, fontSize: 13, fontWeight: FontWeight.w500)),
            );
          }).toList(),
          onChanged: onChanged,
          icon: Icon(Icons.keyboard_arrow_down, size: 16, color: isDarkMode ? Colors.white54 : Colors.grey.shade600),
        ),
      ),
    );
  }

  Widget _buildAlumniTile(BuildContext context,String name, String department, String imageUrl) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
        leading: CircleAvatar(radius: 25, backgroundImage: NetworkImage(imageUrl)),
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
        subtitle: Text(department, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey[600])),
        contentPadding: const EdgeInsets.only(bottom: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AlumniProfileDetailsPage(
                name: name,
                imageUrl: imageUrl,
              ),
            ),
          );
        },
      );
  }
}
