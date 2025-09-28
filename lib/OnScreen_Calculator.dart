import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart' show FilteringTextInputFormatter;
import 'package:url_launcher/url_launcher.dart'; // <-- for opening websites
import 'QuickActionsPage.dart'; // Make sure this file exists

void main() {
  runApp(const MaterialApp(
    home: OnScreenCalculator(),
    debugShowCheckedModeBanner: false,
  ));
}

class OnScreenCalculator extends StatefulWidget {
  const OnScreenCalculator({super.key});

  @override
  State<OnScreenCalculator> createState() => _OnScreenCalculatorState();
}

class _OnScreenCalculatorState extends State<OnScreenCalculator> {
  final _formKey = GlobalKey<FormState>();

  String? selectedStream;
  double? cutoffResult;
  List<dynamic> allColleges = [];

  final physicsController = TextEditingController();
  final chemistryController = TextEditingController();
  final mathsController = TextEditingController();
  final economicsController = TextEditingController();
  final commerceController = TextEditingController();
  final accountancyController = TextEditingController();
  final bmOrCaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCollegeData();
  }

  Future<void> _loadCollegeData() async {
    try {
      final String data =
          await rootBundle.loadString("assets/engineering_colleges.json");
      setState(() {
        allColleges = json.decode(data);
      });
    } catch (e) {
      print("Error loading college data: $e");
    }
  }

  void calculateCutoff() {
    double result = 0.0;

    if (selectedStream == "Engineering" || selectedStream == "Science") {
      final maths = double.tryParse(mathsController.text) ?? 0;
      final chem = double.tryParse(chemistryController.text) ?? 0;
      final phy = double.tryParse(physicsController.text) ?? 0;
      result = maths + ((chem + phy) / 2);
    } else if (selectedStream == "Arts") {
      final eco = double.tryParse(economicsController.text) ?? 0;
      final com = double.tryParse(commerceController.text) ?? 0;
      final acc = double.tryParse(accountancyController.text) ?? 0;
      final bmOrCa = double.tryParse(bmOrCaController.text) ?? 0;
      result = (eco + com + acc + bmOrCa) / 2;
    }

    setState(() {
      cutoffResult = result;
    });
  }

  void resetForm() {
    physicsController.clear();
    chemistryController.clear();
    mathsController.clear();
    economicsController.clear();
    commerceController.clear();
    accountancyController.clear();
    bmOrCaController.clear();
    setState(() {
      cutoffResult = null;
      selectedStream = null;
    });
  }

  Widget buildInputFields() {
    switch (selectedStream) {
      case "Engineering":
      case "Science":
        return Column(
          children: [
            _buildStyledTextField("Physics", physicsController),
            _buildStyledTextField("Chemistry", chemistryController),
            _buildStyledTextField("Maths", mathsController),
          ],
        );
      case "Arts":
        return Column(
          children: [
            _buildStyledTextField("Economics", economicsController),
            _buildStyledTextField("Commerce", commerceController),
            _buildStyledTextField("Accountancy", accountancyController),
            _buildStyledTextField(
                "Business Maths / Computer Applications", bmOrCaController),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStyledTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black54),
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(color: Colors.blueAccent, width: 2.0),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        ),
      ),
    );
  }

  Future<void> showEligibleColleges() async {
    if (selectedStream == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select a stream first.")),
      );
      return;
    }

    if (cutoffResult == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please calculate your cutoff first.")),
      );
      return;
    }

    String assetPath = "";
    if (selectedStream == "Engineering") {
      assetPath = "assets/engineering_colleges.json";
    } else if (selectedStream == "Arts") {
      assetPath = "assets/arts_colleges.json";
    } else if (selectedStream == "Science") {
      assetPath = "assets/science_colleges.json";
    }

    try {
      final String data = await rootBundle.loadString(assetPath);
      final List<dynamic> colleges = json.decode(data);

      showDialog(
        context: context,
        builder: (context) {
          return CollegeDialog(
            colleges: colleges,
            userCutoff: cutoffResult!,
            selectedStream: selectedStream!,
          );
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading colleges: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(
        title: const Text("OnScreen Calculator",
            style: TextStyle(
                color: Colors.black87, fontWeight: FontWeight.w600)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 60,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Stream dropdown
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButtonFormField<String>(
                      value: selectedStream,
                      decoration: const InputDecoration(
                        labelText: "Select Your Stream",
                        labelStyle: TextStyle(color: Colors.black54),
                        prefixIcon: Icon(Icons.person, color: Colors.blueGrey),
                        border: InputBorder.none,
                      ),
                      icon: const Icon(Icons.arrow_drop_down,
                          color: Colors.blueGrey),
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                      items: const [
                        DropdownMenuItem(
                            value: "Engineering", child: Text("Engineering")),
                        DropdownMenuItem(value: "Arts", child: Text("Arts")),
                        DropdownMenuItem(value: "Science", child: Text("Science")),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedStream = value;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Input fields
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Enter Subject Marks",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54),
                      ),
                      const SizedBox(height: 10),
                      buildInputFields(),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: calculateCutoff,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1976D2),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        icon: const Icon(Icons.calculate),
                        label: const Text("Calculate"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: resetForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF90A4AE),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        icon: const Icon(Icons.refresh),
                        label: const Text("Reset"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const QuickActionsPage()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text("Next"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (cutoffResult != null) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFDCEDC8), Color(0xFFBBDEFB)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text("Your Cut-off Result",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87)),
                        const SizedBox(height: 8),
                        Text("${cutoffResult!.toStringAsFixed(2)}",
                            style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87)),
                        Text("Based on your $selectedStream stream marks",
                            style: const TextStyle(color: Colors.black54)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: showEligibleColleges,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1976D2),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    icon: const Icon(Icons.school),
                    label:
                        const Text("View Colleges", style: TextStyle(fontSize: 18)),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Dialog
class CollegeDialog extends StatefulWidget {
  final List<dynamic> colleges;
  final double userCutoff;
  final String selectedStream;

  const CollegeDialog({
    super.key,
    required this.colleges,
    required this.userCutoff,
    required this.selectedStream,
  });

  @override
  State<CollegeDialog> createState() => _CollegeDialogState();
}

class _CollegeDialogState extends State<CollegeDialog> {
  String searchQuery = "";
  String? selectedLocation;

  Future<void> _launchWebsite(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<dynamic> filteredColleges = widget.colleges.where((college) {
      final hasEligibleCourse = (college['courses'] as List<dynamic>)
          .any((course) => widget.userCutoff >= (course['cutoff'] is num
              ? course['cutoff'].toDouble()
              : double.tryParse(course['cutoff'].toString()) ?? 0));

      final matchesName = college['name']
          .toString()
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
      final matchesLocation = selectedLocation == null ||
          selectedLocation == "All" ||
          college['location'] == selectedLocation;

      return hasEligibleCourse && matchesName && matchesLocation;
    }).toList();

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16),
        width: double.maxFinite,
        constraints: const BoxConstraints(maxHeight: 600),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${widget.selectedStream} Colleges",
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: "Search College",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: const EdgeInsets.all(12),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: selectedLocation,
                  hint: const Text("All Locations"),
                  items: const [
                    DropdownMenuItem(value: "All", child: Text("All Colleges")),
                    DropdownMenuItem(value: "Chennai", child: Text("Chennai")),
                    DropdownMenuItem(value: "Madurai", child: Text("Madurai")),
                    DropdownMenuItem(value: "Sivakasi", child: Text("Sivakasi")),
                    DropdownMenuItem(
                        value: "Virudhunagar", child: Text("Virudhunagar")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedLocation = value == "All" ? null : value;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: filteredColleges.isEmpty
                  ? const Center(child: Text("No colleges found"))
                  : ListView.builder(
                      itemCount: filteredColleges.length,
                      itemBuilder: (context, index) {
                        final college = filteredColleges[index];
                        final collegeName = college['name'] ?? "N/A";
                        final location = college['location'] ?? "N/A";

                        final eligibleCourses =
                            (college['courses'] as List<dynamic>)
                                .where((course) => widget.userCutoff >=
                                    (course['cutoff'] is num
                                        ? course['cutoff'].toDouble()
                                        : double.tryParse(course['cutoff']
                                                .toString()) ??
                                            0))
                                .toList();

                        return Column(
                          children: [
                            Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            collegeName,
                                            style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        _buildEligibilityTag(eligibleCourses),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      location,
                                      style: const TextStyle(
                                          fontSize: 14, color: Colors.grey),
                                    ),
                                    const SizedBox(height: 10),
                                    ...eligibleCourses.map((course) {
                                      final courseName = course['name'];
                                      final cutoff = course['cutoff'] is num
                                          ? course['cutoff'].toDouble()
                                          : double.tryParse(
                                                  course['cutoff'].toString()) ??
                                              0;
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4.0),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Course: $courseName",
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black87,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              "Cutoff: $cutoff",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.green[700],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                    const SizedBox(height: 8),
                                    if (college['websiteUrl'] != null &&
                                        college['websiteUrl'].toString().isNotEmpty)
                                      GestureDetector(
                                        onTap: () =>
                                            _launchWebsite(college['websiteUrl']),
                                        child: Text(
                                          "Apply Now",
                                          style: const TextStyle(
                                            color: Colors.blue,
                                            decoration:
                                                TextDecoration.underline,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        );
                      },
                    ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEligibilityTag(List<dynamic> courses) {
    bool hasEligibleCourse = courses.isNotEmpty;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: hasEligibleCourse ? Colors.green[100] : Colors.red[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        hasEligibleCourse ? "Eligible" : "Not Eligible",
        style: TextStyle(
          color: hasEligibleCourse ? Colors.green[800] : Colors.red[800],
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
