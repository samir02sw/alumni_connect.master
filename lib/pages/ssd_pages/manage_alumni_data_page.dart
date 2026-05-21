import 'package:flutter/material.dart';

class ManageAlumniDataPage extends StatefulWidget {
  const ManageAlumniDataPage({super.key});

  @override
  State<ManageAlumniDataPage> createState() => _ManageAlumniDataPageState();
}

class _ManageAlumniDataPageState extends State<ManageAlumniDataPage> {
  final List<Map<String, String>> _alumniData = [
    {
      'name': 'Sarah Jenkins',
      'department': 'Computer Science',
      'year': '2021',
      'email': 'sarah.j@example.com',
      'initials': 'SJ',
    },
    {
      'name': 'David Kim',
      'department': 'Business Administration',
      'year': '2019',
      'email': 'd.kim49@example.com',
      'initials': 'DK',
    },
    {
      'name': 'Emily Chen',
      'department': 'Electrical Engineering',
      'year': '2022',
      'email': 'echen_elec@example.com',
      'initials': 'EC',
    },
    {
      'name': 'Marcus Robinson',
      'department': 'Marketing',
      'year': '2018',
      'email': 'marcus.r@example.com',
      'initials': 'MR',
    },
    {
      'name': 'Anita Lopez',
      'department': 'Graphic Design',
      'year': '2023',
      'email': 'anita.art@example.com',
      'initials': 'AL',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Manage Alumni Data', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildFilterBar(),
          _buildAlumniListHeader(),
          Expanded(child: _buildAlumniList()),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search alumni, ID, or dept...',
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildFilterChip('Department'),
          _buildFilterChip('Grad Year'),
          _buildFilterChip('Status'),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Chip(
      label: Row(
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          const Icon(Icons.arrow_drop_down, size: 16, color: Colors.black54),
        ],
      ),
      backgroundColor: Colors.white,
      shape: StadiumBorder(side: BorderSide(color: Colors.grey.shade300)),
    );
  }

  Widget _buildAlumniListHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('${_alumniData.length} ALUMNI FOUND', style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.download_outlined, color: Color(0xFF008080)),
            label: const Text('Export Report', style: TextStyle(color: Color(0xFF008080))),
          ),
        ],
      ),
    );
  }

  Widget _buildAlumniList() {
    return ListView.builder(
      itemCount: _alumniData.length,
      itemBuilder: (context, index) {
        final alumni = _alumniData[index];
        return ListTile(
          leading: CircleAvatar(
            child: Text(alumni['initials']!),
          ),
          title: Text(alumni['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('${alumni['department']} • ${alumni['year']}\n${alumni['email']}'),
          trailing: IconButton(
            icon: const Icon(Icons.edit, color: Color(0xFF008080)),
            onPressed: () {},
          ),
        );
      },
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: 1, // Alumni is selected
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF008080),
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
        BottomNavigationBarItem(icon: Icon(Icons.people_outlined), label: 'Alumni'),
        BottomNavigationBarItem(icon: Icon(Icons.event_outlined), label: 'Events'),
        BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Communication'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
      ],
    );
  }
}
