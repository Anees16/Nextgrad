import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TNEA_Result extends StatelessWidget {
  final Map<String, dynamic> studentData;

  const TNEA_Result({super.key, required this.studentData});

  /// Calculates the TNEA cutoff score out of 200.
  /// The official formula is: Maths + (Physics + Chemistry) / 2
  double calculateCutoff() {
    int physics = studentData['physicsMarks'] ?? 0;
    int chemistry = studentData['chemistryMarks'] ?? 0;
    int maths = studentData['mathsMarks'] ?? 0;

    double cutoff = (maths).toDouble() + ((physics + chemistry) / 2).toDouble();
    return cutoff;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              color: Colors.blue[900],
              child: Column(
                children: [
                  Text(
                    "GOVERNMENT OF TAMIL NADU \n DIRECTORATE OF TECHNICAL EDUCATION",
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "TNEA 2024 Counselling Portal",
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "OFFICIAL RESULTS PORTAL",
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Results Card
            Center(
              child: Container(
                width: 700,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 4,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    // Title
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "EXAMINATION RESULTS",
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Student Info Table
                    Table(
                      border: TableBorder.all(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(8)),
                      columnWidths: const {
                        0: FlexColumnWidth(2),
                        1: FlexColumnWidth(3),
                      },
                      children: [
                        _buildRow("Student Name", studentData['name'] ?? ""),
                        _buildRow("Register Number",
                            studentData['registrationNumber'] ?? ""),
                        _buildRow(
                            "School Name", studentData['schoolName'] ?? ""),
                        _buildRow("Date of Birth", studentData['dob'] ?? ""),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Subject Wise Marks
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[900],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "SUBJECT-WISE MARKS",
                        style: GoogleFonts.roboto(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Table(
                      border: TableBorder.all(
                          color: Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(8)),
                      columnWidths: const {
                        0: FlexColumnWidth(2),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(2),
                        3: FlexColumnWidth(1),
                      },
                      children: [
                        TableRow(
                          decoration: BoxDecoration(color: Colors.grey[200]),
                          children: [
                            _tableHeader("Subject"),
                            _tableHeader("Marks Obtained"),
                            _tableHeader("Maximum Marks"),
                            _tableHeader("Grade"),
                          ],
                        ),
                        _marksRow("Physics", studentData['physicsMarks']),
                        _marksRow("Chemistry", studentData['chemistryMarks']),
                        _marksRow("Mathematics", studentData['mathsMarks']),
                        _totalRow(),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Buttons
                    ElevatedButton.icon(
                      onPressed: () {
                        double cutoff = calculateCutoff();
                        _showCutoffDialog(context, cutoff);
                      },
                      icon: const Icon(Icons.calculate, color: Colors.white),
                      label: const Text(
                        "Calculate TNEA Cutoff",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 30),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        elevation: 5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context); // Go back to the previous page
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 30),
                        side: BorderSide(color: Colors.blue.shade900),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                      child: Text(
                        "Check Another Result",
                        style: GoogleFonts.roboto(color: Colors.blue[900]),
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Footer
            Column(
              children: [
                Text(
                  "© 2024 Directorate of Technical Education, Tamil Nadu. All rights reserved.",
                  style:
                      GoogleFonts.roboto(fontSize: 12, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  "For queries, contact: helpdesk@tnea.ac.in",
                  style:
                      GoogleFonts.roboto(fontSize: 12, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// Helper for student info row
  TableRow _buildRow(String label, String value) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: Text(label,
              style: GoogleFonts.roboto(
                  fontSize: 14, fontWeight: FontWeight.w500)),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Text(value,
              style: GoogleFonts.roboto(
                  fontSize: 14, fontWeight: FontWeight.w400)),
        ),
      ],
    );
  }

  /// Table header cell
  Widget _tableHeader(String text) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: GoogleFonts.roboto(fontSize: 13, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  /// Marks row with grade
  TableRow _marksRow(String subject, int? marks) {
    int safeMarks = marks ?? 0;
    String grade;
    if (safeMarks >= 90) {
      grade = "A+";
    } else if (safeMarks >= 80) {
      grade = "A";
    } else if (safeMarks >= 70) {
      grade = "B+";
    } else {
      grade = "C";
    }

    return TableRow(
      children: [
        _cell(subject),
        _cell("$safeMarks", bold: true),
        _cell("100"),
        _cell(grade),
      ],
    );
  }

  /// Total row
  TableRow _totalRow() {
    int phy = studentData['physicsMarks'] ?? 0;
    int chem = studentData['chemistryMarks'] ?? 0;
    int maths = studentData['mathsMarks'] ?? 0;
    int total = phy + chem + maths;

    return TableRow(
      decoration: BoxDecoration(color: Colors.blue[900]),
      children: [
        _cell("TOTAL", bold: true, color: Colors.white),
        _cell("$total", bold: true, color: Colors.white),
        _cell("300", color: Colors.white),
        _cell("-", color: Colors.white),
      ],
    );
  }

  /// Cell widget
  Widget _cell(String text, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: GoogleFonts.roboto(
          fontSize: 13,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          color: color ?? Colors.black,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  /// Shows the attractive cutoff dialog.
  void _showCutoffDialog(BuildContext context, double cutoff) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 16,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [Colors.blue.shade50, Colors.blue.shade100],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.shade100,
                  blurRadius: 15,
                  spreadRadius: 5,
                  offset: const Offset(0, 8),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.blue,
                  child: Icon(
                    Icons.school,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "TNEA Cutoff Calculated!",
                  style: GoogleFonts.roboto(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  "Your calculated TNEA Cutoff score out of 200 is:",
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.blue[900],
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      )
                    ],
                  ),
                  child: Text(
                    "${cutoff.toStringAsFixed(2)}",
                    style: GoogleFonts.roboto(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "All the best for your future! ",
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Colors.black54,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[900],
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 30),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "OK",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

