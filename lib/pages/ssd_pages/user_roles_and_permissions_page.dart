import 'package:flutter/material.dart';

class UserRolesAndPermissionsPage extends StatelessWidget {
  const UserRolesAndPermissionsPage({super.key});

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
        title: const Text('User Roles & Permissions', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildAdminListHeader(),
          Expanded(child: _buildAdminList()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: const Text('Add New Admin User'),
        icon: const Icon(Icons.add),
        backgroundColor: const Color(0xFF008080),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search admins by name or role...',
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: const Icon(Icons.search, color: Color(0xFF008080)),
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

  Widget _buildAdminListHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text('Existing Administrators', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text('5 Users', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildAdminList() {
    final admins = [
      {'name': 'Sarah Jenkins', 'role': 'SUPER ADMIN', 'avatar': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200'},
      {'name': 'Michael Chen', 'role': 'CONTENT MODERATOR', 'initials': 'MC'},
      {'name': 'Jessica Alverez', 'role': 'EVENT MANAGER', 'avatar': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200'},
      {'name': 'David Smith', 'role': 'EDITOR', 'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200'},
      {'name': 'Amanda Lee', 'role': 'EDITOR', 'initials': 'AL'},
    ];

    return ListView.builder(
      itemCount: admins.length,
      itemBuilder: (context, index) {
        final admin = admins[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          elevation: 1,
          shadowColor: Colors.grey.withAlpha(30),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: admin.containsKey('avatar') ? NetworkImage(admin['avatar']!) : null,
              child: admin.containsKey('initials') ? Text(admin['initials']!) : null,
            ),
            title: Text(admin['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Chip(
              label: Text(admin['role']!, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
              backgroundColor: _getRoleColor(admin['role']!),
              labelStyle: const TextStyle(color: Colors.white),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            ),
            trailing: const Icon(Icons.more_vert, color: Colors.grey),
          ),
        );
      },
    );
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'SUPER ADMIN':
        return Colors.orange;
      case 'CONTENT MODERATOR':
        return Colors.blue;
      case 'EVENT MANAGER':
        return Colors.red;
      case 'EDITOR':
        return Colors.grey;
      default:
        return Colors.black;
    }
  }
}
