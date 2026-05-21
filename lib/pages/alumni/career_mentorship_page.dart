import 'alumni_event_page.dart';
import 'document_request_page.dart';
import 'experiences_page.dart';
import 'profile_page.dart';
import 'package:alumni_connect/widgets/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

class CareerMentorshipPage extends StatefulWidget {
  final int initialTabIndex;

  const CareerMentorshipPage({super.key, this.initialTabIndex = 0});

  @override
  State<CareerMentorshipPage> createState() => _CareerMentorshipPageState();
}

class _CareerMentorshipPageState extends State<CareerMentorshipPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final int _selectedIndex = 2; // Part of the Experiences/Career section
  String _pageTitle = 'Career';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
        length: 2, vsync: this, initialIndex: widget.initialTabIndex);
    _updateTitle(widget.initialTabIndex);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _updateTitle(_tabController.index);
        });
      }
    });
  }

  void _updateTitle(int index) {
    _pageTitle = index == 0 ? 'Career' : 'Mentorship';
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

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
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ExperiencesPage()),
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
              color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(_pageTitle,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF008080),
          labelColor: const Color(0xFF008080),
          unselectedLabelColor: isDarkMode ? Colors.white70 : Colors.grey,
          tabs: const [
            Tab(text: 'Career'),
            Tab(text: 'Mentorship'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCareerTab(context),
          _buildMentorshipTab(context),
        ],
      ),
      bottomNavigationBar: MyBottomNavigationBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }

  Widget _buildCareerTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildSearchBar(context, 'Search jobs, companies...'),
        const SizedBox(height: 20),
        _buildSectionHeader(context, 'Featured Opportunities'),
        const SizedBox(height: 12),
        _buildJobCard(
          context,
          title: 'Senior Flutter Developer',
          company: 'Tech Solutions Inc.',
          location: 'Remote / Islamabad',
          salary: '\$120k - \$150k',
          logo: Icons.computer,
        ),
        _buildJobCard(
          context,
          title: 'Marketing Manager',
          company: 'Creative Edge',
          location: 'Lahore',
          salary: 'PKR 150k+',
          logo: Icons.campaign,
        ),
        const SizedBox(height: 20),
        _buildSectionHeader(context, 'Recent Postings'),
        _buildJobCard(
          context,
          title: 'Product Designer',
          company: 'UI/UX Hub',
          location: 'Islamabad',
          salary: 'Competitive',
          logo: Icons.design_services,
        ),
      ],
    );
  }

  Widget _buildMentorshipTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildSearchBar(context, 'Find a mentor...'),
        const SizedBox(height: 20),
        _buildSectionHeader(context, 'Recommended Mentors'),
        const SizedBox(height: 12),
        _buildMentorCard(
          context,
          name: 'Dr. Sarah Ahmed',
          expertise: 'Artificial Intelligence & Machine Learning',
          experience: '10+ Years Experience',
          avatarUrl:
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
        ),
        _buildMentorCard(
          context,
          name: 'Mr. Usman Ali',
          expertise: 'Entrepreneurship & Startup Growth',
          experience: 'CEO at TechVantage',
          avatarUrl:
              'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200',
        ),
        const SizedBox(height: 20),
        _buildSectionHeader(context, 'Browse by Expertise'),
        _buildExpertiseGrid(context),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context, String hint) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return TextField(
      style: TextStyle(color: theme.textTheme.bodyLarge?.color),
      decoration: InputDecoration(
        hintText: hint,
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

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: isDarkMode ? Colors.white : Colors.black87,
      ),
    );
  }

  Widget _buildJobCard(
    BuildContext context, {
    required String title,
    required String company,
    required String location,
    required String salary,
    required IconData logo,
  }) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(top: 12),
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
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF008080).withAlpha(20),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(logo, color: const Color(0xFF008080)),
        ),
        title: Text(title,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black87)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(company, style: const TextStyle(color: Color(0xFF008080))),
            const SizedBox(height: 4),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(location,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.payments_outlined,
                        size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(salary,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ],
        ),
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        onTap: () {},
      ),
    );
  }

  Widget _buildMentorCard(
    BuildContext context, {
    required String name,
    required String expertise,
    required String experience,
    required String avatarUrl,
  }) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(top: 12),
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
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(avatarUrl),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: isDarkMode ? Colors.white : Colors.black87)),
                  const SizedBox(height: 4),
                  Text(expertise,
                      style: const TextStyle(
                          color: Color(0xFF008080), fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(experience,
                      style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF008080),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                minimumSize: const Size(0, 32),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Connect', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpertiseGrid(BuildContext context) {
    final categories = [
      {'name': 'Technology', 'icon': Icons.code},
      {'name': 'Business', 'icon': Icons.business_center},
      {'name': 'Design', 'icon': Icons.palette},
      {'name': 'Healthcare', 'icon': Icons.medical_services},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.5,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;
        return Container(
          decoration: BoxDecoration(
            color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(categories[index]['icon'] as IconData,
                  color: const Color(0xFF008080), size: 20),
              const SizedBox(width: 8),
              Text(categories[index]['name'] as String,
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : Colors.black87)),
            ],
          ),
        );
      },
    );
  }
}
