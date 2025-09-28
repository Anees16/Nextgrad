import 'package:flutter/material.dart';
import 'package:new_nextgrad_project/About_Page.dart';
import 'package:new_nextgrad_project/Check_Results1.dart';
import 'package:new_nextgrad_project/College_Ranking_Page.dart';
import 'package:new_nextgrad_project/College_cards.dart';
import 'package:new_nextgrad_project/Explore_Page.dart';
import 'package:new_nextgrad_project/InviteFriendsPage.dart';
import 'package:new_nextgrad_project/Tasks_Page.dart';
import 'CutoffCalculatorPage.dart';
import 'package:google_fonts/google_fonts.dart';

// ✅ Favorites Page
class FavoritesPage extends StatefulWidget {
  final List<Map<String, String>> favoriteColleges;

  const FavoritesPage({Key? key, required this.favoriteColleges})
      : super(key: key);

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  late List<Map<String, String>> _favorites;

  @override
  void initState() {
    super.initState();
    _favorites = List.from(widget.favoriteColleges);
  }

  void _removeFromFavorites(int index) {
    setState(() {
      _favorites.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favorites',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 95, 28, 117),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFFF5EAC9),
      body: _favorites.isEmpty
          ? Center(
              child: Text(
                'Your favorite colleges will appear here.',
                style: GoogleFonts.roboto(fontSize: 16, color: Colors.black87),
              ),
            )
          : ListView.builder(
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final college = _favorites[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        college['image'] ?? 'assets/default_college.jpg',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      college['name'] ?? 'Unknown College',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    subtitle: Text(
                      college['location'] ?? 'Location not available',
                      style: GoogleFonts.roboto(color: Colors.grey, fontSize: 13),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => _removeFromFavorites(index),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// ✅ Main Quick Actions Page
class QuickActionsPage extends StatefulWidget {
  const QuickActionsPage({super.key});

  @override
  State<QuickActionsPage> createState() => _QuickActionsPageState();
}

class _QuickActionsPageState extends State<QuickActionsPage> {
  int _selectedIndex = 0;

  List<Map<String, String>> favoriteColleges = [
    {
      'name': 'Anna University',
      'location': 'Chennai, Tamil Nadu',
      'image': 'assets/anna_university.png',
    },
    {
      'name': 'IIT Madras',
      'location': 'Chennai, Tamil Nadu',
      'image': 'assets/iit_madras.png',
    },
  ];

  // ✅ Page switcher
  Widget _getSelectedPage() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomePage();
      case 1:
        return const CutoffCalculatorPage();
      case 2:
        return const CollegesPage();
      case 3:
        return const CollegeRankingPage();
      default:
        return _buildHomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'NextGrad',  
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 95, 28, 117),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FavoritesPage(favoriteColleges: favoriteColleges),
                ),
              );
            },
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      backgroundColor: const Color(0xFFF5EAC9),
      body: SafeArea(child: _getSelectedPage()),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calculate), label: 'Calculator'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Colleges'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Ranking'),
        ],
      ),
    );
  }

  // ✅ Drawer
  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 95, 28, 117),
            ),
            accountName: Text(
              'Aneesha S',
              style: GoogleFonts.poppins(
                  fontSize: 17, fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(
              'aneesha@gmail.com',
              style: GoogleFonts.roboto(fontSize: 13),
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundImage: AssetImage('assets/profilee.webp'),
            ),
          ),
          _drawerItem(Icons.home, 'Home', () {
            Navigator.pop(context);
            setState(() => _selectedIndex = 0);
          }),
          _drawerItem(Icons.explore, 'Explore',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExplorePage()))),
          _drawerItem(Icons.task, 'Tasks',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TasksPage()))),
          _drawerItem(Icons.info, 'About',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutPage()))),
          const Divider(),
          _drawerItem(Icons.logout, 'Sign Out', () => Navigator.pop(context)),
        ],
      ),
    );
  }

  ListTile _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title, style: GoogleFonts.roboto(fontSize: 15)),
      onTap: onTap,
    );
  }

  // ✅ Home Page with Quick Actions and Updates
  Widget _buildHomePage() {
    double cardSize = MediaQuery.of(context).size.width / 2 - 28;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              'assets/nextimg.jpg',
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.25,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Quick Actions',
            style:
                GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1,
            children: [
              _buildActionCard(
                  icon: Icons.calculate,
                  color: Colors.deepPurple,
                  title: 'Calculate Cutoff',
                  subtitle: 'Enter PCM Marks',
                  onTap: () {
                    setState(() => _selectedIndex = 1);
                  }),
              _buildActionCard(
                  icon: Icons.search,
                  color: Colors.green,
                  title: 'TNEA Results',
                  subtitle: 'Match your Marks',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Check_Result()),
                    );
                  }),
              _buildActionCard(
                  icon: Icons.bookmark,
                  color: Colors.indigo,
                  title: 'Top Colleges',
                  subtitle: 'View Rankings',
                  onTap: () {
                    setState(() => _selectedIndex = 3);
                  }),
              _buildActionCard(
                  icon: Icons.save,
                  color: Colors.red,
                  title: 'Saved',
                  subtitle: 'Liked Colleges',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            FavoritesPage(favoriteColleges: favoriteColleges),
                      ),
                    );
                  }),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Recent Updates',
            style:
                GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          const UpdateTile(
              title: 'New cutoff trends available',
              subtitle: 'Updated 2 hours ago',
              color: Colors.blue),
          const SizedBox(height: 12),
          const UpdateTile(
              title: 'Anna University admission dates announced',
              subtitle: 'Updated 1 day ago',
              color: Colors.green),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                  colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
            ),
            padding: const EdgeInsets.symmetric(vertical: 22),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                StatsItem(title: '500+', subtitle: 'Colleges'),
                StatsItem(title: '50K+', subtitle: 'Students'),
                StatsItem(title: '94%', subtitle: 'Success Rate'),
              ],
            ),
          ),
          const SizedBox(height: 70),
        ],
      ),
    );
  }

  Widget _buildActionCard(
      {required IconData icon,
      required Color color,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(2, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.15),
              radius: 26,
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 10),
            Text(title,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 4),
            Text(subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                    fontSize: 12, color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }
}

// ✅ Update Tile Widget
class UpdateTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;

  const UpdateTile(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 4,
              offset: const Offset(1, 2)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 5, backgroundColor: color),
          const SizedBox(width: 10),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600, fontSize: 14)),
              const SizedBox(height: 4),
              Text(subtitle,
                  style: GoogleFonts.roboto(
                      color: Colors.grey.shade600, fontSize: 12)),
            ],
          ))
        ],
      ),
    );
  }
}

// ✅ Stats Item Widget
class StatsItem extends StatelessWidget {
  final String title;
  final String subtitle;

  const StatsItem({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title,
            style: GoogleFonts.poppins(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(subtitle,
            style: GoogleFonts.roboto(color: Colors.white70, fontSize: 13)),
      ],
    );
  }
}
