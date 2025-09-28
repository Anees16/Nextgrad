import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  final String appVersion = "1.0.0";
  final String developerName = "NextGrad Team";
  final String termsUrl = "https://www.nextgrad.com/terms";
  final String privacyUrl = "https://www.nextgrad.com/privacy";

  Future<void> _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A40),
      appBar: AppBar(
        backgroundColor: Color(0xFF1A1A40),
        elevation: 0,
        title: Text(
          'About NextGrad',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Description Card
            Card(
              color: Color(0xFF27275A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'NextGrad is your personalized college recommendation and student management platform. '
                  'It helps students track marks, find suitable colleges, check cutoffs, and manage applications efficiently. '
                  'With NextGrad, students can make informed decisions and plan their higher education journey seamlessly.',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Color(0xFFD6F0FF),
                    height: 1.5,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            // Version Card
            Card(
              color: Color(0xFF27275A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: Icon(Icons.info, color: Color(0xFF87CEEB)),
                title: Text(
                  'App Version',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Color(0xFFD6F0FF),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  appVersion,
                  style: GoogleFonts.poppins(
                    color: Colors.grey[300],
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            // Developer Info Card
            Card(
              color: Color(0xFF27275A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: Icon(Icons.developer_mode, color: Color(0xFF87CEEB)),
                title: Text(
                  'Developer',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Color(0xFFD6F0FF),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  developerName,
                  style: GoogleFonts.poppins(
                    color: Colors.grey[300],
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            // Terms & Privacy Card
            Card(
              color: Color(0xFF27275A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.description, color: Color(0xFF87CEEB)),
                    title: Text(
                      'Terms & Conditions',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Color(0xFFD6F0FF),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 16),
                    onTap: () => _launchURL(termsUrl),
                  ),
                  Divider(color: Colors.grey[700], height: 0),
                  ListTile(
                    leading: Icon(Icons.privacy_tip, color: Color(0xFF87CEEB)),
                    title: Text(
                      'Privacy Policy',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Color(0xFFD6F0FF),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 16),
                    onTap: () => _launchURL(privacyUrl),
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
