// File: college_details_page.dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CollegeDetailsPage extends StatefulWidget {
  final Map<String, dynamic> college;

  const CollegeDetailsPage({super.key, required this.college});

  @override
  State<CollegeDetailsPage> createState() => _CollegeDetailsPageState();
}

class _CollegeDetailsPageState extends State<CollegeDetailsPage> {
  Future<void> _launchUrl(String url) async {
    if (url.isEmpty) {
      return;
    }
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final college = widget.college;
    final bool isEngineering = college['category'] == 'Engineering';

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeaderSection(college),
            const SizedBox(height: 16.0),
            _buildCollegeDetailsSection(college),
            const SizedBox(height: 16.0),
            _buildAccreditationSection(college),
            const SizedBox(height: 16.0),
            _buildCoursesSection(college),
            const SizedBox(height: 16.0),
            _buildDepartmentsSection(college),
            const SizedBox(height: 16.0),
            _buildCampusFacilitiesSection(college),
            const SizedBox(height: 16.0),
            _buildPlacementSection(college),
            const SizedBox(height: 16.0),
            _buildStudentActivitiesSection(college),
            const SizedBox(height: 24.0),
            _buildApplyButton(),
            const SizedBox(height: 24.0),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection(Map<String, dynamic> college) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF3B5998),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: const Icon(
              Icons.school,
              size: 40,
              color: Color(0xFF3B5998),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            college['name'] ?? 'Madras Institute of Technology',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 5),
          Text(
            'Affiliated to ${college['affiliated_university'] ?? 'Anna University, Chennai'}',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF4C75B6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              college['tag'] ?? 'Excellence in Engineering Education Since 1949 - Nurturing Innovation, Inspiring Leaders, Building Tomorrow\'s Engineers',
              style: const TextStyle(
                color: Colors.white,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMetricCard(Icons.star, college['rating'] ?? '4.2', 'Rating'),
              _buildMetricCard(Icons.leaderboard, '${college['rank'] ?? '73'}', 'NIRF Rank'),
              _buildMetricCard(Icons.verified, college['naac_grade'] ?? 'A++', 'NAAC Grade'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF4C75B6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.yellow, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF3B5998),
        ),
      ),
    );
  }

  Widget _buildCard({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(16.0),
  }) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }

  Widget _buildCollegeDetailsSection(Map<String, dynamic> college) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline, color: Color(0xFF3B5998)),
              const SizedBox(width: 8),
              _buildSectionHeader('College Details'),
            ],
          ),
          const SizedBox(height: 8),
          _buildCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildContactInfo(Icons.location_on, 'Location', college['location'] ?? 'Chromepet, Chennai, Tamil Nadu 600044', () => _launchUrl('https://maps.google.com/?q=${college['location']}')),
                const SizedBox(height: 10),
                _buildContactInfo(Icons.phone, 'Phone', college['phone'] ?? '+91-44-2235-1000', () => _launchUrl('tel:${college['phone']}')),
                const SizedBox(height: 10),
                _buildContactInfo(Icons.email, 'Email', college['email'] ?? 'mit@mitindia.edu', () => _launchUrl('mailto:${college['email']}')),
                const SizedBox(height: 10),
                _buildContactInfo(Icons.public, 'Website', college['website'] ?? 'www.mitindia.edu', () => _launchUrl('http://${college['website']}')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String label, String value, VoidCallback onTap) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF3B5998), size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF3B5998),
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAccreditationSection(Map<String, dynamic> college) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.verified_user, color: Color(0xFF3B5998)),
              const SizedBox(width: 8),
              _buildSectionHeader('Accreditation & Recognition'),
            ],
          ),
          const SizedBox(height: 8),
          _buildCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAccreditationItem('NAAC A++', Icons.star_border),
                _buildAccreditationItem('NBA Approved', Icons.check_circle_outline),
                _buildAccreditationItem('AICTE Approved', Icons.thumb_up_alt_outlined),
                _buildAccreditationItem('NIRF Rank 73', Icons.leaderboard_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccreditationItem(String title, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF3B5998), size: 30),
        const SizedBox(height: 4),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildCoursesSection(Map<String, dynamic> college) {
    List<Map<String, dynamic>> courses = [
      {
        'name': 'B.Tech Computer Science & Engineering',
        'duration': '4 Years',
        'seats': '120 seats',
        'fee': '₹2,50,000/year',
        'avg_package': '₹12.5 LPA avg',
        'rating': 4.5,
      },
      {
        'name': 'B.Tech Electronics & Communication',
        'duration': '4 Years',
        'seats': '90 seats',
        'fee': '₹2,50,000/year',
        'avg_package': '₹10.2 LPA avg',
        'rating': 4.3,
      },
      {
        'name': 'B.Tech Mechanical Engineering',
        'duration': '4 Years',
        'seats': '120 seats',
        'fee': '₹2,50,000/year',
        'avg_package': '₹9.8 LPA avg',
        'rating': 4.2,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.book, color: Color(0xFF3B5998)),
              const SizedBox(width: 8),
              _buildSectionHeader('Courses Offered'),
            ],
          ),
          const SizedBox(height: 8),
          _buildCard(
            child: Column(
              children: courses.map((course) => _buildCourseItem(course)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseItem(Map<String, dynamic> course) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                course['name'],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 16),
                  const SizedBox(width: 4),
                  Text('${course['rating']}'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCourseDetail(Icons.access_time, course['duration']),
              _buildCourseDetail(Icons.people, course['seats']),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCourseDetail(Icons.currency_rupee, course['fee']),
              _buildCourseDetail(Icons.work, course['avg_package']),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Eligibility: 12th with PCM (75%+)'),
          const SizedBox(height: 4),
          Row(
            children: [
              const Text('Exams: '),
              _buildChip('JEE Main'),
              _buildChip('TNEA'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCourseDetail(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(text),
      ],
    );
  }

  Widget _buildDepartmentsSection(Map<String, dynamic> college) {
    List<Map<String, dynamic>> departments = [
      {'name': 'Computer Science Engineering', 'members': '45 Faculty Members', 'icon': Icons.computer},
      {'name': 'Electronics & Communication', 'members': '38 Faculty Members', 'icon': Icons.radio},
      {'name': 'Mechanical Engineering', 'members': '42 Faculty Members', 'icon': Icons.engineering},
      {'name': 'Civil Engineering', 'members': '35 Faculty Members', 'icon': Icons.architecture},
      {'name': 'Electrical & Electronics', 'members': '32 Faculty Members', 'icon': Icons.electric_bolt},
      {'name': 'Information Technology', 'members': '28 Faculty Members', 'icon': Icons.storage},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.group, color: Color(0xFF3B5998)),
              const SizedBox(width: 8),
              _buildSectionHeader('Departments'),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.8,
            ),
            itemCount: departments.length,
            itemBuilder: (context, index) {
              return _buildDepartmentItem(departments[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDepartmentItem(Map<String, dynamic> department) {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(department['icon'], color: const Color(0xFF3B5998)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    department['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              department['members'],
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampusFacilitiesSection(Map<String, dynamic> college) {
    List<Map<String, dynamic>> facilities = [
      {
        'icon': Icons.house,
        'title': 'Hostel',
        'description': 'Separate hostels for boys & girls with 3,000+ capacity\n24/7 Security, Wi-Fi, Mess facilities'
      },
      {
        'icon': Icons.library_books,
        'title': 'Central Library',
        'description': '3-floor library with 2.5 lakh+ books & digital resources\n24x7 access, AC reading halls, e-journals'
      },
      {
        'icon': Icons.science,
        'title': 'Advanced Labs',
        'description': 'State-of-the-art labs with modern equipment\n120+ labs across all departments'
      },
      {
        'icon': Icons.sports_soccer,
        'title': 'Sports Complex',
        'description': 'Multi-sport facilities including cricket, football, basketball\nOlympic-size swimming pool, gymnasium'
      },
      {
        'icon': Icons.wifi,
        'title': 'Campus Wi-Fi',
        'description': 'High-speed internet connectivity across campus\n1 Gbps dedicated leased line'
      },
      {
        'icon': Icons.school,
        'title': 'Smart Classrooms',
        'description': '100+ smart classrooms with modern AV equipment\nInteractive whiteboards, projectors'
      },
      {
        'icon': Icons.lightbulb,
        'title': 'Innovation Center',
        'description': 'Startup incubation and research facility\n3D printing, prototyping labs'
      },
      {
        'icon': Icons.fastfood,
        'title': 'Food Courts',
        'description': 'Multiple dining options across campus\nHygienic, affordable, variety of cuisines'
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.school, color: Color(0xFF3B5998)),
              const SizedBox(width: 8),
              _buildSectionHeader('Campus Facilities & Highlights'),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.0,
            ),
            itemCount: facilities.length,
            itemBuilder: (context, index) {
              return _buildFacilityItem(facilities[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFacilityItem(Map<String, dynamic> facility) {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(facility['icon'], color: const Color(0xFF3B5998), size: 30),
            const SizedBox(height: 8),
            Text(
              facility['title'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              facility['description'],
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlacementSection(Map<String, dynamic> college) {
    List<Map<String, dynamic>> placementData = [
      {'value': '₹45 LPA', 'label': 'Highest Package', 'color': Colors.blue},
      {'value': '₹12.5 LPA', 'label': 'Average Package', 'color': Colors.blue},
      {'value': '92%', 'label': 'Placement Rate', 'color': Colors.blue},
      {'value': '500+', 'label': 'Companies Visit', 'color': Colors.blue},
    ];

    List<String> topRecruiters = ['Google', 'Microsoft', 'Amazon', 'TCS', 'Infosys', 'Wipro', 'Accenture', 'L&T'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.work, color: Color(0xFF3B5998)),
              const SizedBox(width: 8),
              _buildSectionHeader('Placement Records'),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.0,
            ),
            itemCount: placementData.length,
            itemBuilder: (context, index) {
              return _buildPlacementCard(placementData[index]);
            },
          ),
          const SizedBox(height: 16.0),
          const Text(
            'Top Recruiters:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: topRecruiters.map((recruiter) => _buildRecruiterLogo(recruiter)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPlacementCard(Map<String, dynamic> data) {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      color: Colors.white,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                data['value'],
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: data['color'],
                ),
              ),
              Text(
                data['label'],
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecruiterLogo(String recruiterName) {
    return Chip(
      label: Text(recruiterName),
      backgroundColor: Colors.grey.shade200,
    );
  }

  Widget _buildStudentActivitiesSection(Map<String, dynamic> college) {
    List<Map<String, dynamic>> activities = [
      {'icon': Icons.groups, 'title': 'Technical Clubs (Robotics, Coding, AI/ML)'},
      {'icon': Icons.music_note, 'title': 'Cultural Societies (Dance, Music, Drama)'},
      {'icon': Icons.sports_football, 'title': 'Sports Teams (Cricket, Football, Basketball)'},
      {'icon': Icons.military_tech, 'title': 'NSS & NCC Units'},
      {'icon': Icons.account_balance, 'title': 'Student Government Association'},
      {'icon': Icons.work_outline, 'title': 'Professional Societies (IEEE, ACM, ASME)'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.people_alt, color: Color(0xFF3B5998)),
              const SizedBox(width: 8),
              _buildSectionHeader('Student Clubs & Activities'),
            ],
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            itemBuilder: (context, index) {
              return _buildActivityItem(activities[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(Map<String, dynamic> activity) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.only(bottom: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Icon(activity['icon'], color: const Color(0xFF3B5998)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                activity['title'],
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApplyButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Apply Now button pressed!'),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3B5998),
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
        child: const Text(
          'Apply Now',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 4.0),
      child: Chip(
        label: Text(label),
        backgroundColor: Colors.grey.shade200,
        labelStyle: const TextStyle(fontSize: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.0),
          side: const BorderSide(color: Colors.transparent),
        ),
      ),
    );
  }
}