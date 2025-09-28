import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({Key? key}) : super(key: key);

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  // Sample task data
  List<Map<String, dynamic>> tasks = [
    {
      'title': 'Complete Profile',
      'dueDate': '2025-09-05',
      'completed': false,
    },
    {
      'title': 'Enter Marks',
      'dueDate': '2025-09-07',
      'completed': true,
    },
    {
      'title': 'Upload Documents',
      'dueDate': '2025-09-10',
      'completed': false,
    },
    {
      'title': 'Verify Email',
      'dueDate': '2025-09-03',
      'completed': true,
    },
  ];

  double getCompletionPercentage() {
    if (tasks.isEmpty) return 0;
    int completedCount = tasks.where((task) => task['completed']).length;
    return completedCount / tasks.length;
  }

  @override
  Widget build(BuildContext context) {
    double completion = getCompletionPercentage();

    return Scaffold(
      backgroundColor: Color(0xFF1A1A40),
      appBar: AppBar(
        backgroundColor: Color(0xFF1A1A40),
        elevation: 0,
        title: Text(
          'Tasks',
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFFD6F0FF),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Progress Card
            Card(
              color: Color(0xFF27275A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'Overall Progress',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Color(0xFFD6F0FF),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: completion,
                      backgroundColor: Colors.grey[800],
                      color: Color(0xFF87CEEB),
                      minHeight: 12,
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${(completion * 100).toStringAsFixed(0)}% Completed',
                      style: GoogleFonts.poppins(
                        color: Color(0xFFD6F0FF),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            // Task List
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  var task = tasks[index];
                  return Card(
                    color: Color(0xFF27275A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Checkbox(
                        value: task['completed'],
                        activeColor: Color(0xFF87CEEB),
                        onChanged: (bool? value) {
                          setState(() {
                            task['completed'] = value;
                          });
                        },
                      ),
                      title: Text(
                        task['title'],
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Color(0xFFD6F0FF),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(
                        'Due: ${task['dueDate']}',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[400],
                        ),
                      ),
                      trailing: Icon(
                        Icons.notifications,
                        color: Color(0xFF87CEEB),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
