import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({Key? key}) : super(key: key);

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final TextEditingController _searchController = TextEditingController();

  List<String> filters = ["B.E", "B.Tech", "Chennai", "Fees < 1L", "Top Rated"];
  String selectedFilter = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A40), // Dark navy background
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A40),
        elevation: 0,
        title: Text(
          "Explore",
          style: GoogleFonts.poppins(
            color: const Color(0xFFD6F0FF),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Search colleges, courses...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.white),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 🔘 Filter Chips
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                itemBuilder: (context, index) {
                  final filter = filters[index];
                  final isSelected = selectedFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter,
                          style: GoogleFonts.poppins(
                            color: isSelected ? Colors.black : Colors.white,
                          )),
                      selected: isSelected,
                      onSelected: (value) {
                        setState(() {
                          selectedFilter = value ? filter : "";
                        });
                      },
                      selectedColor: const Color(0xFF87CEEB),
                      backgroundColor: Colors.white.withOpacity(0.1),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // ⭐ Popular Colleges Section
            _sectionTitle("Popular Colleges"),
            const SizedBox(height: 10),
            SizedBox(
              height: 160,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _collegeCard("IIT Madras", "Chennai", "assets/iit.jpg"),
                  _collegeCard("Anna University", "Chennai", "assets/anna.jpg"),
                  _collegeCard("PSG Tech", "Coimbatore", "assets/psg.jpg"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🎯 Recommended Section
            _sectionTitle("Recommended for You"),
            const SizedBox(height: 10),
            Column(
              children: [
                _recommendedCard("SRM University", "B.Tech - CSE", "₹2.5 L / year"),
                _recommendedCard("VIT Vellore", "B.E - ECE", "₹2.2 L / year"),
              ],
            ),
            const SizedBox(height: 20),

            // 🆕 New Courses Section
            _sectionTitle("New Courses"),
            const SizedBox(height: 10),
            Column(
              children: [
                _courseCard("AI & Data Science", "Duration: 4 yrs", "Rating: 4.8"),
                _courseCard("Cybersecurity", "Duration: 4 yrs", "Rating: 4.7"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        color: const Color(0xFFD6F0FF),
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _collegeCard(String name, String location, String imagePath) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(imagePath, height: 90, width: 140, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(location,
                    style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _recommendedCard(String college, String course, String fees) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.school, color: Colors.white),
        title: Text(college,
            style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text("$course • $fees", style: const TextStyle(color: Colors.grey)),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
      ),
    );
  }

  Widget _courseCard(String name, String details, String rating) {
    return Card(
      color: Colors.white.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.book, color: Colors.white),
        title: Text(name,
            style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text("$details • $rating", style: const TextStyle(color: Colors.grey)),
      ),
    );
  }
}
