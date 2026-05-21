import 'package:flutter/material.dart';

class MyBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const MyBottomNavigationBar({super.key, required this.selectedIndex, required this.onItemTapped});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      type: BottomNavigationBarType.fixed, // Added to stabilize rendering
      onTap: (index) {
        onItemTapped(index);
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.event),
          label: 'Events',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.document_scanner),
          label: 'Documents',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.work),
          label: 'Experiences',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
      selectedItemColor: const Color(0xFF008080),
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      backgroundColor: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF0D1117) : Colors.white,
    );
  }
}
