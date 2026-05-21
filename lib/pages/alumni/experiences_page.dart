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
        title: const Text('Experiences', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.5)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: _buildSearchBar(context),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: _buildFilterChips(context),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: _experiences.length,
              itemBuilder: (context, index) {
                final experience = _experiences[index];
                return _buildExperienceCard(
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
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF008080), Color(0xFF00BFB2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF008080).withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton(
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
          backgroundColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
        ),
      ),
      bottomNavigationBar: MyBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87),
        decoration: InputDecoration(
          hintText: 'Search experiences, people...',
          hintStyle: TextStyle(color: isDarkMode ? Colors.white24 : Colors.grey.shade400, fontSize: 14),
          prefixIcon: Icon(Icons.search_rounded, color: isDarkMode ? Colors.white30 : Colors.grey.shade400),
          filled: true,
          fillColor: Colors.transparent,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.0),
            borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade100),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.0),
            borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade100),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18.0),
            borderSide: const BorderSide(color: Color(0xFF008080), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildFilterBtn(Icons.tune_rounded, 'Filter', isDarkMode),
          const SizedBox(width: 12),
          _buildChoiceChip('Latest', true, isDarkMode),
          const SizedBox(width: 10),
          _buildChoiceChip('Career', false, isDarkMode, onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const CareerMentorshipPage(initialTabIndex: 0)));
          }),
          const SizedBox(width: 10),
          _buildChoiceChip('Mentorship', false, isDarkMode, onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const CareerMentorshipPage(initialTabIndex: 1)));
          }),
        ],
      ),
    );
  }

  Widget _buildFilterBtn(IconData icon, String label, bool isDarkMode) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: isDarkMode ? Colors.white70 : Colors.black87),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87, fontWeight: FontWeight.w700, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildChoiceChip(String label, bool isSelected, bool isDarkMode, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected 
              ? const Color(0xFF008080) 
              : (isDarkMode ? const Color(0xFF161B22) : Colors.white),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFF008080) : (isDarkMode ? Colors.white10 : Colors.grey.shade200)
          ),
          boxShadow: isSelected ? [
            BoxShadow(
              color: const Color(0xFF008080).withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ] : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : (isDarkMode ? Colors.white70 : Colors.black54),
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            fontSize: 13,
          ),
        ),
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
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDarkMode ? 0.4 : 0.05),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF008080).withOpacity(0.3), width: 1.5),
                  ),
                  child: CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(author, 
                          style: TextStyle(
                              fontWeight: FontWeight.w900, 
                              fontSize: 16,
                              letterSpacing: -0.3,
                              color: isDarkMode ? Colors.white : Colors.black87)),
                      Text(classInfo, 
                          style: TextStyle(
                              color: isDarkMode ? Colors.white30 : Colors.grey.shade500, 
                              fontWeight: FontWeight.w700,
                              fontSize: 11)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(timeAgo, 
                      style: TextStyle(
                          color: isDarkMode ? Colors.white38 : Colors.grey.shade600, 
                          fontWeight: FontWeight.w800,
                          fontSize: 10)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, 
                    style: TextStyle(
                        fontSize: 20, 
                        fontWeight: FontWeight.w900, 
                        height: 1.2,
                        letterSpacing: -0.6,
                        color: isDarkMode ? Colors.white : Colors.black87)),
                const SizedBox(height: 12),
                Text(content, 
                    style: TextStyle(
                        color: isDarkMode ? Colors.white60 : Colors.grey.shade700, 
                        height: 1.6,
                        fontSize: 14.5)),
              ],
            ),
          ),
          if (imageUrl != null) ...[
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: AspectRatio(
                  aspectRatio: 1.8,
                  child: kIsWeb 
                      ? Image.network(imageUrl, fit: BoxFit.cover) 
                      : (imageUrl.startsWith('http') 
                          ? Image.network(imageUrl, fit: BoxFit.cover) 
                          : Image.file(File(imageUrl), fit: BoxFit.cover)),
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Row(
              children: [
                _buildModernAction(Icons.favorite_rounded, likes, isDarkMode),
                const SizedBox(width: 8),
                _buildModernAction(Icons.chat_bubble_rounded, comments, isDarkMode, 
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
                  }
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.bookmark_rounded, 
                      color: isDarkMode ? Colors.white12 : Colors.grey.shade300, size: 24),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernAction(IconData icon, String count, bool isDarkMode, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.white.withOpacity(0.03) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF008080)),
            const SizedBox(width: 8),
            Text(count, 
                style: TextStyle(
                    color: isDarkMode ? Colors.white54 : Colors.grey.shade700, 
                    fontWeight: FontWeight.w800,
                    fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
