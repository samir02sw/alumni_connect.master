import 'package:flutter/material.dart';

class CommunicationPage extends StatefulWidget {
  const CommunicationPage({super.key});

  @override
  State<CommunicationPage> createState() => _CommunicationPageState();
}

class _CommunicationPageState extends State<CommunicationPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // Rebuild the widget to update the FAB
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
        elevation: 1,
        shadowColor: isDarkMode ? Colors.black : Colors.grey.shade200,
        toolbarHeight: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF008080),
          labelColor: const Color(0xFF008080),
          unselectedLabelColor: isDarkMode ? Colors.white70 : Colors.grey.shade600,
          tabs: const [
            Tab(text: 'Messages'),
            Tab(text: 'Forums'),
            Tab(text: 'Groups'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMessagesList(context),
          _buildForumsPage(context),
          _buildGroupsPage(context),
        ],
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget? _buildFloatingActionButton() {
    switch (_tabController.index) {
      case 0: // Messages
        return FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF008080),
          child: const Icon(Icons.message, color: Colors.white),
        );
      case 1: // Forums
        return FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF008080),
          child: const Icon(Icons.create, color: Colors.white),
        );
      case 2: // Groups
        return FloatingActionButton(
          onPressed: () {},
          backgroundColor: const Color(0xFF008080),
          child: const Icon(Icons.group_add, color: Colors.white),
        );
      default:
        return null;
    }
  }

  Widget _buildMessagesList(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildMessageTile(context, 'Computer Science Alumni', 'Hey, are you attending the alumni meet?', 'https://i.imgur.com/tLwTrE6.jpg'),
        _buildMessageTile(context, 'Electrical Engineering Alumni', 'The event is scheduled for next month.', 'https://i.imgur.com/8Km9tMy.jpg'),
        _buildMessageTile(context, 'Business Administration Alumni', 'Check out the new job postings!', 'https://i.imgur.com/2y48n8p.png'),
        _buildMessageTile(context, 'Pharmacy Alumni', 'The deadline for the scholarship is approaching.', 'https://i.imgur.com/O1zZJ4B.png'),
        _buildMessageTile(context, 'All Alumni', 'The alumni network is growing!', 'https://i.imgur.com/tLwTrE6.jpg'),
      ],
    );
  }

  Widget _buildMessageTile(BuildContext context, String title, String subtitle, String imageUrl) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      leading: CircleAvatar(radius: 25, backgroundImage: NetworkImage(imageUrl)),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
      subtitle: Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey[600])),
      contentPadding: const EdgeInsets.only(bottom: 16),
    );
  }

  Widget _buildForumsPage(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildForumTopic(context, 'Flutter Development', 'Discuss anything related to Flutter and Dart.', '1.2k posts'),
        _buildForumTopic(context, 'Career Advice', 'Share and receive career advice from fellow alumni.', '890 posts'),
        _buildForumTopic(context, 'Job Postings', 'Find and post job opportunities.', '3.4k posts'),
        _buildForumTopic(context, 'Startup Corner', 'Connect with fellow entrepreneurs.', '560 posts'),
      ],
    );
  }

  Widget _buildForumTopic(BuildContext context, String title, String subtitle, String postInfo) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
      ),
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
        subtitle: Text(subtitle, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black54)),
        trailing: Text(postInfo, style: TextStyle(color: isDarkMode ? Colors.white54 : Colors.grey.shade600)),
        onTap: () {},
      ),
    );
  }

  Widget _buildGroupsPage(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildGroupTile(context, 'Tech Innovators', 'A group for alumni in the tech industry.', 'https://i.imgur.com/2y48n8p.png'),
        _buildGroupTile(context, 'Marketing Gurus', 'Connect with marketing professionals.', 'https://i.imgur.com/tLwTrE6.jpg'),
        _buildGroupTile(context, 'Finance Experts', 'For alumni in the finance sector.', 'https://i.imgur.com/O1zZJ4B.png'),
        _buildGroupTile(context, 'Entrepreneurship Club', 'Share and discuss startup ideas.', 'https://i.imgur.com/8Km9tMy.jpg'),
      ],
    );
  }

  Widget _buildGroupTile(BuildContext context, String name, String description, String imageUrl) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
      ),
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(imageUrl),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDarkMode ? Colors.white : Colors.black87)),
                  const SizedBox(height: 4),
                  Text(description, style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey.shade700)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF008080),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Join'),
            )
          ],
        ),
      ),
    );
  }
}
