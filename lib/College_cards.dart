import  'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'college_details_page.dart'; // Import the new page file

class CollegesPage extends StatefulWidget {
  const CollegesPage({super.key});

  @override
  State<CollegesPage> createState() => _CollegesPageState();
}

class _CollegesPageState extends State<CollegesPage> {
  String selectedFilter = 'All';
  String searchQuery = '';
  String selectedCategory = 'Engineering';

  final List<String> filters = ['All', 'Government', 'Private', 'Autonomous'];
  final List<String> categories = ['Engineering', 'Arts and Science'];

  final List<Map<String, dynamic>> colleges = [
    // --- Chennai Colleges ---
    {
      'name': 'IIT Madras',
      'location': 'Chennai',
      'tag': 'Government',
      'category': 'Engineering',
      'cutoff': 98.5,
      'placement': 99,
      'rank': 1,
      'branches': ['CSE', 'ECE', 'MECH', 'Civil', 'AI & DS'],
      'website': 'https://www.iitm.ac.in/',
    },
    {
      'name': 'Anna University',
      'location': 'Chennai',
      'tag': 'Government',
      'category': 'Engineering',
      'cutoff': 96.0,
      'placement': 95,
      'rank': 2,
      'branches': ['CSE', 'ECE', 'IT', 'EEE', 'Civil'],
      'website': 'https://www.annauniv.edu/',
    },
    {
      'name': 'SSN College of Engineering',
      'location': 'Chennai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 94.5,
      'placement': 92,
      'rank': 4,
      'branches': ['CSE', 'IT', 'AI & DS', 'ECE'],
      'website': 'https://www.ssn.edu.in/',
    },
    {
      'name': 'Sairam Engineering College',
      'location': 'Chennai',
      'tag': 'Autonomous',
      'category': 'Engineering',
      'cutoff': 92.1,
      'placement': 88,
      'rank': 7,
      'branches': ['CSE', 'ECE', 'AI & DS', 'IT'],
      'website': 'https://www.sairam.edu.in/sec/',
    },
    {
      'name': 'Easwari Engineering College',
      'location': 'Chennai',
      'tag': 'Autonomous',
      'category': 'Engineering',
      'cutoff': 90.5,
      'placement': 85,
      'rank': 9,
      'branches': ['CSE', 'AI & ML', 'IT'],
      'website': 'https://www.easwariengg.ac.in/',
    },
    {
      'name': 'Rajalakshmi Engineering College',
      'location': 'Chennai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 89.7,
      'placement': 82,
      'rank': 11,
      'branches': ['CSE', 'ECE', 'Civil', 'AI & ML'],
      'website': 'https://www.rajalakshmi.org/',
    },
    {
      'name': 'Saveetha Engineering College',
      'location': 'Chennai',
      'tag': 'Autonomous',
      'category': 'Engineering',
      'cutoff': 88.6,
      'placement': 84,
      'rank': 13,
      'branches': ['CSE', 'IT', 'EEE', 'Mechanical'],
      'website': 'https://www.saveetha.ac.in/sec/',
    },
    {
      'name': 'Loyola-ICAM College',
      'location': 'Chennai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 86.9,
      'placement': 80,
      'rank': 14,
      'branches': ['ECE', 'EEE', 'MECH'],
      'website': 'https://www.licet.ac.in/',
    },
    {
      'name': 'Vel Tech Rangarajan',
      'location': 'Chennai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 85.1,
      'placement': 78,
      'rank': 16,
      'branches': ['CSE', 'AI', 'ECE'],
      'website': 'https://veltech.edu.in/',
    },
    {
      'name': 'Hindustan Institute of Tech',
      'location': 'Chennai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 84.5,
      'placement': 77,
      'rank': 17,
      'branches': ['CSE', 'ECE', 'AI & DS'],
      'website': 'https://hindustanuniv.ac.in/',
    },
    {
      'name': 'Jerusalem College of Engineering',
      'location': 'Chennai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 82.8,
      'placement': 76,
      'rank': 19,
      'branches': ['CSE', 'IT', 'Mechanical'],
      'website': 'https://jerusalemengg.ac.in/',
    },
    {
      'name': 'Prince Shri Venkateshwara Engg College',
      'location': 'Chennai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 81.2,
      'placement': 72,
      'rank': 21,
      'branches': ['CSE', 'ECE', 'Civil'],
      'website': 'https://www.psvec.ac.in/',
    },
    {
      'name': 'Jeppiaar Engineering College',
      'location': 'Chennai',
      'tag': 'Autonomous',
      'category': 'Engineering',
      'cutoff': 83.6,
      'placement': 75,
      'rank': 20,
      'branches': ['CSE', 'IT', 'EEE'],
      'website': 'https://www.jeppiaarengg.org/',
    },
    {
      'name': 'DMI College of Engineering',
      'location': 'Chennai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 80.9,
      'placement': 70,
      'rank': 22,
      'branches': ['CSE', 'ECE'],
      'website': 'https://www.dmice.ac.in/',
    },
    {
      'name': 'Meenakshi Sundararajan Engineering College',
      'location': 'Chennai',
      'tag': 'Autonomous',
      'category': 'Engineering',
      'cutoff': 86.0,
      'placement': 83,
      'rank': 12,
      'branches': ['CSE', 'ECE', 'AI'],
      'website': 'https://www.mscengg.edu.in/',
    },
    // --- Madurai Engineering Colleges ---
    {
      'name': 'Thiagarajar College of Engineering',
      'location': 'Madurai',
      'tag': 'Government',
      'category': 'Engineering',
      'cutoff': 93.3,
      'placement': 91,
      'rank': 6,
      'branches': ['CSE', 'ECE', 'AI', 'MECH'],
      'website': 'https://www.tce.edu/',
    },
    {
      'name': 'Velammal College of Engineering',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 88.7,
      'placement': 85,
      'rank': 10,
      'branches': ['CSE', 'IT', 'AI & ML'],
      'website': 'https://vcet.ac.in/',
    },
    {
      'name': 'K.L.N. College of Engineering',
      'location': 'Madurai',
      'tag': 'Autonomous',
      'category': 'Engineering',
      'cutoff': 87.0,
      'placement': 82,
      'rank': 15,
      'branches': ['CSE', 'IT', 'MECH'],
      'website': 'https://www.klnce.edu/',
    },
    {
      'name': 'SACS MAVMM Engineering College',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 84.0,
      'placement': 78,
      'rank': 18,
      'branches': ['CSE', 'ECE'],
      'website': 'https://www.mavmm.org/',
    },
    {
      'name': 'Latha Mathavan Engineering College',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 83.0,
      'placement': 76,
      'rank': 23,
      'branches': ['CSE', 'AI'],
      'website': 'https://lmet.in/',
    },
    {
      'name': 'Madurai Institute of Engineering & Technology',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 82.5,
      'placement': 74,
      'rank': 24,
      'branches': ['CSE', 'EEE'],
      'website': 'https://miet.edu/',
    },
    {
      'name': 'Vaigai College of Engineering',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 81.8,
      'placement': 70,
      'rank': 25,
      'branches': ['CSE', 'Mechanical'],
      'website': 'https://vaigaicollege.edu.in/',
    },
    {
      'name': 'Rajas Institute of Technology',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 80.3,
      'placement': 69,
      'rank': 26,
      'branches': ['ECE', 'CSE'],
      'website': 'http://www.rajasit.com/',
    },
    {
      'name': 'Solamalai College of Engineering',
      'location': 'Madurai',
      'tag': 'Autonomous',
      'category': 'Engineering',
      'cutoff': 82.0,
      'placement': 73,
      'rank': 27,
      'branches': ['CSE', 'AI & DS'],
      'website': 'https://solamalaice.ac.in/',
    },
    {
      'name': 'SVN College of Engineering',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Engineering',
      'cutoff': 79.9,
      'placement': 68,
      'rank': 28,
      'branches': ['CSE', 'ECE'],
      'website': 'http://svncollegeofengineering.ac.in/',
    },
    // --- Madurai Arts and Science Colleges ---
    {
      'name': 'The American College',
      'location': 'Madurai',
      'tag': 'Autonomous',
      'category': 'Arts and Science',
      'courses': ['B.A. English', 'B.Sc. Physics', 'B.Com', 'B.B.A.'],
      'website': 'https://americancollege.edu.in/',
    },
    {
      'name': 'Lady Doak College',
      'location': 'Madurai',
      'tag': 'Autonomous',
      'category': 'Arts and Science',
      'courses': [
        'B.A. History',
        'B.Sc. Mathematics',
        'B.Com (CA)',
        'B.A. Economics',
      ],
      'website': 'https://www.ladydoakcollege.edu.in/',
    },
    {
      'name': 'Thiagarajar College',
      'location': 'Madurai',
      'tag': 'Autonomous',
      'category': 'Arts and Science',
      'courses': [
        'B.Sc. Chemistry',
        'B.A. Tamil',
        'B.Com (Hons)',
        'B.Sc. Computer Science',
      ],
      'website': 'https://www.tce.edu/',
    },
    {
      'name': 'Madura College',
      'location': 'Madurai',
      'tag': 'Autonomous',
      'category': 'Arts and Science',
      'courses': ['B.Sc. Zoology', 'B.A. Economics', 'B.Com', 'B.Sc. Botany'],
      'website': 'https://maduracollege.edu.in/',
    },
    {
      'name': 'Fatima College',
      'location': 'Madurai',
      'tag': 'Autonomous',
      'category': 'Arts and Science',
      'courses': [
        'B.A. English Literature',
        'B.Sc. Physics',
        'B.Com with Computer Applications',
      ],
      'website': 'https://fatimacollegemdu.org/',
    },
    {
      'name': 'Yadava College',
      'location': 'Madurai',
      'tag': 'Autonomous',
      'category': 'Arts and Science',
      'courses': ['B.Sc. Mathematics', 'B.Com', 'B.A. History'],
      'website': 'https://yadavacollege.org/',
    },
    {
      'name': 'Sri Meenakshi Government Arts College for Women',
      'location': 'Madurai',
      'tag': 'Government',
      'category': 'Arts and Science',
      'courses': ['B.A. Tamil Literature', 'B.Sc. Chemistry', 'B.Com'],
      'website': 'https://www.meenakshicollege.com/',
    },
    {
      'name': 'Mannar Thirumalai Naicker College',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Arts and Science',
      'courses': ['B.Sc. Computer Science', 'B.Com (CA)', 'B.B.A.'],
      'website': 'https://mtnc.edu.in/',
    },
    {
      'name': 'Sourashtra College',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Arts and Science',
      'courses': ['B.Com', 'B.Sc. Mathematics', 'B.A. English'],
      'website': 'https://sourashtracollege.in/',
    },
    {
      'name': 'Nadar Mahajana Sangam S. Vellaichamy Nadar College',
      'location': 'Madurai',
      'tag': 'Private',
      'category': 'Arts and Science',
      'courses': ['B.Sc. Information Technology', 'B.Com', 'B.A. History'],
      'website': 'http://nmssvncollege.edu.in/',
    },
  ];

  List<Map<String, dynamic>> get filteredColleges {
    return colleges.where((college) {
      final matchesCategory = college['category'] == selectedCategory;
      final matchesFilter =
          selectedFilter == 'All' || college['tag'] == selectedFilter;
      final matchesSearch =
          college['name'].toLowerCase().contains(searchQuery.toLowerCase()) ||
          college['location'].toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesFilter && matchesSearch;
    }).toList();
  }

  // A helper function to launch the URL.
  Future<void> _launchUrl(String url) async {
    if (url.isEmpty) {
      return;
    }
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      // Show an error to the user if the URL can't be launched.
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Could not launch $url")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$selectedCategory Colleges"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children:
                  categories.map((category) {
                    return ChoiceChip(
                      label: Text(category),
                      selected: selectedCategory == category,
                      onSelected:
                          (_) => setState(() => selectedCategory = category),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search colleges or locations…',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onChanged: (val) => setState(() => searchQuery = val),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children:
                  filters.map((filter) {
                    return ChoiceChip(
                      label: Text(filter),
                      selected: selectedFilter == filter,
                      onSelected:
                          (_) => setState(() => selectedFilter = filter),
                    );
                  }).toList(),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: filteredColleges.length,
                itemBuilder: (context, index) {
                  final college = filteredColleges[index];
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  college['name'],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.teal.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  college['tag'],
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${college['location']}, Tamil Nadu',
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const Divider(height: 20),
                          if (selectedCategory == 'Engineering')
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Cutoff: ${college['cutoff']}"),
                                Text("Placement: ${college['placement']}%"),
                                Text("Rank: #${college['rank']}"),
                              ],
                            ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 6,
                            children:
                                (college[selectedCategory == 'Engineering'
                                            ? 'branches'
                                            : 'courses']
                                        as List<String>)
                                    .map((b) => Chip(label: Text(b)))
                                    .toList(),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  if (college.containsKey('website')) {
                                    _launchUrl(college['website']);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Website URL not available.",
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: const Text("View Website"),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) => CollegeDetailsPage(
                                            college: college,
                                          ),
                                    ),
                                  );
                                },
                                child: const Text("View Details"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (index) {},
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Calculator',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Colleges'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Ranking',
          ),
        ],
      ),
    );
  }
}
