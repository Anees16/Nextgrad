import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class College {
  final int rank;
  final String name;
  final String location;
  final String naacRating;
  final String nirfRank;
  final double avgPlacement;
  final String icon;
  final List<Achievement> achievements;

  College({
    required this.rank,
    required this.name,
    required this.location,
    required this.naacRating,
    required this.nirfRank,
    required this.avgPlacement,
    required this.icon,
    required this.achievements,
  });
}

class Achievement {
  final String title;
  final String description;
  final IconData icon; // Using IconData for achievement icons

  Achievement({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'College Rankings',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey, // A neutral primary color
        scaffoldBackgroundColor: Colors.grey[50], // Very light grey background
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 1.0,
          titleTextStyle: TextStyle(
            color: Colors.blueGrey[800],
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.blueGrey[800]),
        ),
        cardColor: Colors.white, // White card backgrounds
        // Text theme for general use
        textTheme: TextTheme(
          titleLarge: TextStyle(color: Colors.blueGrey[900], fontWeight: FontWeight.bold),
          titleMedium: TextStyle(color: Colors.blueGrey[700]),
          bodyLarge: TextStyle(color: Colors.blueGrey[600]),
          bodyMedium: TextStyle(color: Colors.blueGrey[500]),
          bodySmall: TextStyle(color: Colors.blueGrey[400]),
        ),
        colorScheme: ColorScheme.light(
          primary: Colors.blueGrey,
          secondary: Colors.teal, // A subtle accent color
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          surface: Colors.white,
          onSurface: const Color.fromARGB(255, 72, 95, 106),
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const CollegeRankingPage(),
    );
  }
}

class CollegeRankingPage extends StatefulWidget {
  const CollegeRankingPage({super.key});

  @override
  State<CollegeRankingPage> createState() => _CollegeRankingPageState();
}

class _CollegeRankingPageState extends State<CollegeRankingPage> {
  // Sample data for colleges
  final List<College> colleges = [
    College(
      rank: 1,
      name: "Indian Institute of Technology Delhi",
      location: "New Delhi, India",
      naacRating: "NAAC A++",
      nirfRank: "NIRF Rank: 2",
      avgPlacement: 196.51,
      icon: "🔥", // Using emojis for icons as an example
      achievements: [
        Achievement(
          title: "Leading Engineering Research",
          description: "Pioneering advancements in sustainable energy and quantum computing.",
          icon: Icons.lightbulb_outline,
        ),
        Achievement(
          title: "Impactful Social Initiatives",
          description: "Developing solutions for clean water access and rural education programs.",
          icon: Icons.groups,
        ),
        Achievement(
          title: "Global Partnerships Established",
          description: "Collaborating with top universities worldwide for joint research projects.",
          icon: Icons.language,
        ),
        Achievement(
          title: "Prestigious Faculty Awards",
          description: "Recognized for excellence in teaching and groundbreaking research.",
          icon: Icons.school,
        ),
        Achievement(
          title: "Startup Incubation Hub",
          description: "Nurturing innovative student ventures with mentorship and funding.",
          icon: Icons.rocket_launch,
        ),
        Achievement(
          title: "Sustainable Campus Initiatives",
          description: "Implementing eco-friendly practices to reduce carbon footprint.",
          icon: Icons.eco,
        ),
      ],
    ),
    College(
      rank: 2,
      name: "Indian Institute of Science",
      location: "Bengaluru, Karnataka",
      naacRating: "NAAC A++",
      nirfRank: "NIRF Rank: 1",
      avgPlacement: 198.51,
      icon: "🔬",
      achievements: [
        Achievement(
          title: "Breakthrough Scientific Discoveries",
          description: "Leading research in material science and biotechnology.",
          icon: Icons.biotech,
        ),
        Achievement(
          title: "International Research Collaborations",
          description: "Partnerships with global research institutions for advanced studies.",
          icon: Icons.public,
        ),
        Achievement(
          title: "Doctoral Program Excellence",
          description: "Produces highest number of PhD graduates in India.",
          icon: Icons.post_add,
        ),
      ],
    ),
    College(
      rank: 3,
      name: "IIT Bombay",
      location: "Mumbai, Maharashtra",
      naacRating: "NAAC A++",
      nirfRank: "NIRF Rank: 3",
      avgPlacement: 195.81,
      icon: "⚡",
      achievements: [
        Achievement(
          title: "Innovation and Entrepreneurship",
          description: "Strong ecosystem for student startups and incubation.",
          icon: Icons.lightbulb,
        ),
        Achievement(
          title: "Robust Industry Connections",
          description: "Close ties with leading industries for placements and projects.",
          icon: Icons.business_center,
        ),
      ],
    ),
    College(
      rank: 4,
      name: "IIT Madras",
      location: "Chennai, Tamil Nadu",
      naacRating: "NAAC A++",
      nirfRank: "NIRF Rank: 4",
      avgPlacement: 199.21,
      icon: "🌊",
      achievements: [
        Achievement(
          title: "Advanced Research Facilities",
          description: "State-of-the-art labs for cutting-edge research.",
          icon: Icons.science,
        ),
        Achievement(
          title: "Digital Learning Initiatives",
          description: "Pioneer in online education platforms and MOOCs.",
          icon: Icons.laptop_mac,
        ),
      ],
    ),
    College(
      rank: 5,
      name: "IIT Kanpur",
      location: "Kanpur, Uttar Pradesh",
      naacRating: "NAAC A+",
      nirfRank: "NIRF Rank: 5",
      avgPlacement: 180.00,
      icon: "🚀",
      achievements: [
        Achievement(
          title: "Aerospace Engineering Excellence",
          description: "Renowned for research in aerospace and aeronautics.",
          icon: Icons.rocket,
        ),
        Achievement(
          title: "Robotics and AI Innovations",
          description: "Leading in robotics research and AI development.",
          icon: Icons.android,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Ranked Colleges'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list, color: Theme.of(context).colorScheme.onSurface),
            onPressed: () {
              // Handle filter action
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search colleges by name or location...',
                prefixIcon: Icon(Icons.search, color: Theme.of(context).colorScheme.primary),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100], // Lighter fill for search bar
                contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: colleges.length,
              itemBuilder: (context, index) {
                final college = colleges[index];
                return CollegeCard(college: college);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CollegeCard extends StatelessWidget {
  final College college;

  const CollegeCard({super.key, required this.college});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CollegeDetailPage(college: college),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondary.withOpacity(0.1), // Subtle accent background
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Center(
                  child: Text(
                    '#${college.rank}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      college.name,
                      style: Theme.of(context).textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      college.location,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4.0),
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: [
                        _buildInfoChip(context, college.naacRating, Icons.verified),
                        _buildInfoChip(context, college.nirfRank, Icons.military_tech),
                        _buildInfoChip(context, 'Avg ₹${college.avgPlacement.toStringAsFixed(2)}L', Icons.currency_rupee),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(BuildContext context, String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: Colors.grey[100], // Light grey background for chips
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 4.0),
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class CollegeDetailPage extends StatelessWidget {
  final College college;

  const CollegeDetailPage({super.key, required this.college});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(college.name),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // College Header Section
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.secondary.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            child: Center(
                              child: Text(
                                college.icon,
                                style: const TextStyle(fontSize: 30),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  college.name,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
                                ),
                                const SizedBox(height: 4.0),
                                Text(
                                  college.location,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24, thickness: 1, color: Colors.grey),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildDetailItem(context, 'Rank', '#${college.rank}'),
                          _buildDetailItem(context, 'NIRF', college.nirfRank),
                          _buildDetailItem(context, 'NAAC', college.naacRating),
                          _buildDetailItem(context, 'Avg. Placement', '₹${college.avgPlacement.toStringAsFixed(2)}L'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24.0),

              // Achievements Section
              Text(
                'Notable Achievements',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 20),
              ),
              const SizedBox(height: 16.0),
              ListView.builder(
                shrinkWrap: true, // Important for nested list views
                physics: const NeverScrollableScrollPhysics(), // Disable scrolling for nested list
                itemCount: college.achievements.length,
                itemBuilder: (context, index) {
                  final achievement = college.achievements[index];
                  return AchievementCard(achievement: achievement);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(BuildContext context, String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 4.0),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}

class AchievementCard extends StatelessWidget {
  final Achievement achievement;

  const AchievementCard({super.key, required this.achievement});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Icon(achievement.icon, color: Theme.of(context).colorScheme.secondary, size: 24),
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    achievement.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    achievement.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
