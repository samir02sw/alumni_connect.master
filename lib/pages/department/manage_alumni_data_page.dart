import 'package:flutter/material.dart';

class ManageAlumniDataPage extends StatefulWidget {
  const ManageAlumniDataPage({super.key});

  @override
  State<ManageAlumniDataPage> createState() => _ManageAlumniDataPageState();
}

class _ManageAlumniDataPageState extends State<ManageAlumniDataPage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : const Color(0xFFF7F9FC),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Manage Alumni Data',
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
              decoration: InputDecoration(
                hintText: 'Search alumni...',
                hintStyle: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey),
                prefixIcon: Icon(Icons.search, color: isDarkMode ? Colors.white54 : Colors.grey),
                filled: true,
                fillColor: isDarkMode ? const Color(0xFF161B22) : Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                _buildAlumniTile(context, 'John Doe', 'Class of 2018, Computer Science', 'https://i.imgur.com/tLwTrE6.jpg'),
                _buildAlumniTile(context, 'Jane Smith', 'Class of 2020, Electrical Engineering', 'https://i.imgur.com/8Km9tMy.jpg'),
                _buildAlumniTile(context, 'Peter Jones', 'Class of 2019, Business Administration', 'https://i.imgur.com/2y48n8p.png'),
                _buildAlumniTile(context, 'Peter Jones', 'Class of 2019, Business Administration', 'https://i.imgur.com/2y48n8p.png'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {},
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF008080),
        unselectedItemColor: Colors.grey.shade600,
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Alumni'),
          BottomNavigationBarItem(icon: Icon(Icons.event_outlined), label: 'Events'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Communication'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildAlumniTile(BuildContext context, String name, String details, String imageUrl) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isDarkMode ? Colors.white10 : Colors.transparent),
      ),
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(radius: 25, backgroundImage: NetworkImage(imageUrl)),
        title: Text(name, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
        subtitle: Text(details, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey.shade600)),
        trailing: PopupMenuButton<String>(
          icon: Icon(Icons.more_vert, color: isDarkMode ? Colors.white54 : Colors.grey),
          onSelected: (value) {},
          itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
            const PopupMenuItem<String>(value: 'edit', child: Text('Edit')),
            const PopupMenuItem<String>(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }
}
