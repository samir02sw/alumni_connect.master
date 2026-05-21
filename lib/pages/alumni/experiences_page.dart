import 'add_experience_page.dart';
import 'alumni_event_page.dart';
import 'career_mentorship_page.dart';
import 'comments_page.dart';
import 'document_request_page.dart';
import 'profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';
import 'package:alumni_connect/widgets/bottom_navigation_bar.dart';

class ExperiencesPage extends StatefulWidget {
  const ExperiencesPage({super.key});

  @override
  State<ExperiencesPage> createState() => _ExperiencesPageState();
}

class _ExperiencesPageState extends State<ExperiencesPage> {
  final List<Map<String, String?>> _experiences = [
    {
      'author': 'Ali Khan',
      'classInfo': 'Class of 2020 - CS',
      'timeAgo': '2d ago',
      'avatarUrl': 'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200',
      'title': 'My Journey into AI Development',
      'content': 'It\'s been a long but rewarding journey since graduation. Here are a few things I learned along the way that might help...',
      'imageUrl': null,
      'likes': '24',
      'comments': '8',
    },
    {
      'author': 'Fatima Ahmed',
      'classInfo': 'Class of 2018 - Business',
      'timeAgo': '5d ago',
      'avatarUrl': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
      'title': 'Launching a Startup: The Highs and Lows',
      'content': 'Starting my own business was the hardest thing I\'ve ever done. Here\'s a glimpse into the process and some advice for aspiring...',
      'imageUrl': 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=200',
      'likes': '156',
      'comments': '42',
    },
    {
      'author': 'Bilal Hassan',
      'classInfo': 'Class of 2019 - SE',
      'timeAgo': '1w ago',
      'avatarUrl': 'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=200',
      'title': 'Embracing Continuous Learning',
      'content': 'The tech world moves fast. In this post, I\'m sharing my thoughts on why continuous learning is crucial for career growth and...',
      'imageUrl': null,
      'likes': '45',
      'comments': '12',
    },
  ];

  int _selectedIndex = 2;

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
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DocumentRequestPage()),
        );
        break;
      case 2:
        // Already on this page
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProfilePage()),
        );
        break;
    }
  }

  void _addExperience(Map<String, String?> newExperience) {
    setState(() {
      _experiences.insert(0, newExperience);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Experiences', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: _buildSearchBar(context),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: _buildFilterChips(context),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: _experiences.map((experience) => _buildExperienceCard(
                    context,
                    author: experience['author']!,
                    classInfo: experience['classInfo']!,
                    timeAgo: experience['timeAgo']!,
                    avatarUrl: experience['avatarUrl']!,
                    title: experience['title']!,
                    content: experience['content']!,
                    imageUrl: experience['imageUrl'],
                    likes: experience['likes']!,
                    comments: experience['comments']!,
                  )).toList(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newExperience = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddExperiencePage()),
          );
          if (newExperience != null) {
            final Map<String, String?> safeExperience = Map<String, String?>.from(newExperience as Map);
            _addExperience(safeExperience);
          }
        },
        backgroundColor: const Color(0xFF008080),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: MyBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return TextField(
      style: TextStyle(color: theme.textTheme.bodyLarge?.color),
      decoration: InputDecoration(
        hintText: 'Search experiences, people...',
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ActionChip(
            avatar: Icon(Icons.filter_list, color: isDarkMode ? Colors.white70 : Colors.black54),
            label: Text('Filter', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54)),
            onPressed: () {},
            backgroundColor: isDarkMode ? const Color(0xFF161B22) : Colors.white,
            shape: StadiumBorder(side: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade300)),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: const Text('Latest'),
            selected: true,
            onSelected: (bool selected) {},
            selectedColor: const Color(0xFF008080).withAlpha(40),
            labelStyle: const TextStyle(color: Color(0xFF008080), fontWeight: FontWeight.bold),
            shape: const StadiumBorder(),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: Text('Career', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54)),
            selected: false,
            onSelected: (bool selected) {
              if (selected) {
                 Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CareerMentorshipPage(initialTabIndex: 0)),
                );
              }
            },
            backgroundColor: isDarkMode ? const Color(0xFF161B22) : Colors.white,
            shape: const StadiumBorder(),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: Text('Mentorship', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54)),
            selected: false,
            onSelected: (bool selected) {
              if (selected) {
                 Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CareerMentorshipPage(initialTabIndex: 1)),
                );
              }
            },
            backgroundColor: isDarkMode ? const Color(0xFF161B22) : Colors.white,
            shape: const StadiumBorder(),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(
    BuildContext context,
    {
    required String author,
    required String classInfo,
    required String timeAgo,
    required String avatarUrl,
    required String title,
    required String content,
    String? imageUrl,
    required String likes,
    required String comments,
  }) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(avatarUrl),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(author, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
                    Text(classInfo, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
                const Spacer(),
                Text(timeAgo, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 16),
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
            const SizedBox(height: 8),
            Text(content, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54)),
            if (imageUrl != null) ...[
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: kIsWeb 
                    ? Image.network(imageUrl) 
                    : (imageUrl.startsWith('http') ? Image.network(imageUrl) : Image.file(File(imageUrl))),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.thumb_up_alt_outlined, size: 20, color: Colors.grey),
                const SizedBox(width: 4),
                Text(likes, style: const TextStyle(color: Colors.grey)),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CommentsPage(
                          author: author,
                          classInfo: classInfo,
                          timeAgo: timeAgo,
                          title: title,
                          content: content,
                        ),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.comment_outlined, size: 20, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(comments, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
                const Spacer(),
                const Icon(Icons.bookmark_border, size: 20, color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
