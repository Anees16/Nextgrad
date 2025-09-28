import 'package:flutter/material.dart';

class CourseSelectionPage extends StatefulWidget {
  final String selectedStream;
  final double cutoff;

  const CourseSelectionPage({
    super.key,
    required this.selectedStream,
    required this.cutoff,
  });

  @override
  State<CourseSelectionPage> createState() => _CourseSelectionPageState();
}

class _CourseSelectionPageState extends State<CourseSelectionPage> {
  String? selectedCourse;
  List<String> chosenCourses = [];

  @override
  Widget build(BuildContext context) {
    // -------------------- FULL COLLEGE DATASET --------------------
    final List<Map<String, dynamic>> colleges = [
      // ENGINEERING COLLEGES
      {
        "name": "Anna University",
        "location": "Chennai",
        "type": "Engineering",
        "courses": [
          {"name": "B.E Computer Science and Engineering", "cutoff": 180.0},
          {"name": "B.E Mechanical Engineering", "cutoff": 170.0},
          {"name": "B.E Civil Engineering", "cutoff": 165.0},
          {
            "name": "B.E Electrical and Electronics Engineering",
            "cutoff": 175.0
          },
          {"name": "B.Tech Information Technology", "cutoff": 178.0},
          {
            "name": "B.Tech Artificial Intelligence and Data Science",
            "cutoff": 182.0
          },
        ]
      },
      {
        "name": "Hindustan Institute of Technology",
        "location": "Chennai",
        "type": "Engineering",
        "courses": [
          {"name": "B.E Aeronautical Engineering", "cutoff": 165.0},
          {"name": "B.E Automobile Engineering", "cutoff": 160.0},
          {
            "name": "B.Tech Computer Science and Business Systems",
            "cutoff": 170.0
          },
          {
            "name": "B.E Electronics and Communication Engineering",
            "cutoff": 172.0
          },
          {"name": "B.Tech Information Technology", "cutoff": 168.0},
        ]
      },
      {
        "name": "Saveetha Engineering College",
        "location": "Chennai",
        "type": "Engineering",
        "courses": [
          {"name": "B.E Computer Science and Engineering", "cutoff": 180.0},
          {
            "name": "B.E Electrical and Electronics Engineering",
            "cutoff": 178.0
          },
          {"name": "B.Tech Information Technology", "cutoff": 175.0},
          {"name": "B.E Civil Engineering", "cutoff": 165.0},
          {"name": "B.E Mechanical Engineering", "cutoff": 170.0},
        ]
      },
      {
        "name": "Thiagarajar College of Engineering",
        "location": "Madurai",
        "type": "Engineering",
        "courses": [
          {"name": "B.E Civil Engineering", "cutoff": 165.0},
          {
            "name": "B.E Electrical and Electronics Engineering",
            "cutoff": 168.0
          },
          {"name": "B.E Mechanical Engineering", "cutoff": 170.0},
          {"name": "B.E Computer Science and Engineering", "cutoff": 178.0},
          {
            "name": "B.Tech Artificial Intelligence and Data Science",
            "cutoff": 180.0
          },
        ]
      },
      {
        "name": "Velammal College of Engineering",
        "location": "Madurai",
        "type": "Engineering",
        "courses": [
          {"name": "B.E Computer Science and Engineering", "cutoff": 175.0},
          {
            "name": "B.E Electronics and Communication Engineering",
            "cutoff": 170.0
          },
          {
            "name": "B.E Electrical and Electronics Engineering",
            "cutoff": 168.0
          },
          {"name": "B.E Civil Engineering", "cutoff": 160.0},
          {"name": "B.E Mechanical Engineering", "cutoff": 162.0},
        ]
      },

      // ARTS & SCIENCE COLLEGES
      {
        "name": "Loyola College",
        "location": "Chennai",
        "type": "Arts & Science",
        "courses": [
          {"name": "B.Com General", "cutoff": 160.0},
          {"name": "B.Com Computer Applications", "cutoff": 165.0},
          {"name": "B.Com Corporate Secretaryship", "cutoff": 162.0},
          {"name": "B.Sc Computer Science", "cutoff": 150.0},
          {"name": "B.A Economics", "cutoff": 155.0},
          {"name": "B.A English Literature", "cutoff": 150.0},
        ]
      },
      {
        "name": "Stella Maris College",
        "location": "Chennai",
        "type": "Arts & Science",
        "courses": [
          {"name": "B.Com General", "cutoff": 158.0},
          {"name": "B.Com Accounting and Finance", "cutoff": 162.0},
          {"name": "B.Com Computer Applications", "cutoff": 160.0},
          {"name": "B.A Economics", "cutoff": 150.0},
          {"name": "B.A English Literature", "cutoff": 148.0},
          {"name": "B.Sc Mathematics", "cutoff": 152.0},
        ]
      },
      {
        "name": "Madurai Kamaraj University",
        "location": "Madurai",
        "type": "Arts & Science",
        "courses": [
          {"name": "B.Com General", "cutoff": 155.0},
          {"name": "B.Com Computer Applications", "cutoff": 158.0},
          {"name": "B.A Economics", "cutoff": 150.0},
          {"name": "B.A History", "cutoff": 145.0},
          {"name": "B.Sc Physics", "cutoff": 148.0},
          {"name": "B.Sc Chemistry", "cutoff": 150.0},
        ]
      },
      {
        "name": "The American College",
        "location": "Madurai",
        "type": "Arts & Science",
        "courses": [
          {"name": "B.Com General", "cutoff": 150.0},
          {"name": "B.Com Honours", "cutoff": 160.0},
          {"name": "B.A English Literature", "cutoff": 148.0},
          {"name": "B.A Economics", "cutoff": 152.0},
          {"name": "B.Sc Mathematics", "cutoff": 150.0},
          {"name": "B.Sc Computer Science", "cutoff": 155.0},
        ]
      },

      // PURE SCIENCE COLLEGES
      {
        "name": "Presidency College",
        "location": "Chennai",
        "type": "Science",
        "courses": [
          {"name": "B.Sc Physics", "cutoff": 150.0},
          {"name": "B.Sc Chemistry", "cutoff": 152.0},
          {"name": "B.Sc Mathematics", "cutoff": 155.0},
          {"name": "B.Sc Zoology", "cutoff": 148.0},
          {"name": "B.Sc Botany", "cutoff": 147.0},
        ]
      },
      {
        "name": "American College Science Wing",
        "location": "Madurai",
        "type": "Science",
        "courses": [
          {"name": "B.Sc Physics", "cutoff": 150.0},
          {"name": "B.Sc Chemistry", "cutoff": 152.0},
          {"name": "B.Sc Mathematics", "cutoff": 153.0},
          {"name": "B.Sc Zoology", "cutoff": 149.0},
          {"name": "B.Sc Botany", "cutoff": 147.0},
        ]
      },
    ];
    // -------------------- END DATASET --------------------

    // Filter courses by stream & cutoff
    final eligibleCourses = <String>{};
    for (var college in colleges) {
      if (college["type"] == widget.selectedStream) {
        for (var course in college["courses"]) {
          if ((course["cutoff"] as double) <= widget.cutoff) {
            eligibleCourses.add(course["name"]);
          }
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Choose ${widget.selectedStream} Courses"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedCourse,
              hint: const Text("Select a Course"),
              items: eligibleCourses.map((course) {
                return DropdownMenuItem(
                  value: course,
                  child: Text(course),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCourse = value;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Add Course"),
              onPressed: () {
                if (selectedCourse != null &&
                    !chosenCourses.contains(selectedCourse)) {
                  setState(() {
                    chosenCourses.add(selectedCourse!);
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: chosenCourses.length,
                itemBuilder: (context, index) {
                  final course = chosenCourses[index];
                  return Card(
                    child: ListTile(
                      title: Text(course),
                      trailing: IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () {
                          setState(() {
                            chosenCourses.removeAt(index);
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 50)),
              onPressed: () {
                // ✅ Placeholder navigation to next page (Colleges List)
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Scaffold(
                      appBar: AppBar(title: const Text("Eligible Colleges")),
                      body: const Center(
                        child: Text("Next page will show eligible colleges"),
                      ),
                    ),
                  ),
                );
              },
              child: const Text("NEXT"),
            ),
          ],
        ),
      ),
    );
  }
}
