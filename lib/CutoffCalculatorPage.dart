import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// IMPORTANT: You need to add `url_launcher` to your pubspec.yaml file:
// dependencies:
//   flutter:
//     sdk: flutter
//   url_launcher: ^6.1.10

void main() {
  runApp(const MaterialApp(
    home: CutoffCalculatorPage(),
    debugShowCheckedModeBanner: false,
  ));
}

class CutoffCalculatorPage extends StatefulWidget {
  const CutoffCalculatorPage({super.key});

  @override
  State<CutoffCalculatorPage> createState() => _CutoffCalculatorPageState();
}

class _CutoffCalculatorPageState extends State<CutoffCalculatorPage> {
  final TextEditingController physicsController = TextEditingController();
  final TextEditingController chemistryController = TextEditingController();
  final TextEditingController mathsController = TextEditingController();

  double? cutoff; // out of 200

  // ---------- Combined college data. minCutoff are on 200-scale ----------
  // Added a 'websiteUrl' key to each college map.
  final List<Map<String, dynamic>> colleges = [
    // ---------- Engineering – Chennai ----------
    {
      "name": "IIT Madras",
      "location": "Chennai",
      "type": "Engineering",
      "websiteUrl": "https://www.iitm.ac.in/", // Added website URL
      "courses": [
        {"name": "B.Tech Computer Science and Engineering", "cutoff": 198.0},
        {"name": "B.Tech Electrical Engineering", "cutoff": 195.0},
        {"name": "B.Tech Mechanical Engineering", "cutoff": 190.0},
        {"name": "B.Tech Civil Engineering", "cutoff": 188.0},
        {"name": "B.Tech Aerospace Engineering", "cutoff": 185.0},
        {"name": "B.Tech Chemical Engineering", "cutoff": 182.0},
        {
          "name": "B.Tech Metallurgical and Materials Engineering",
          "cutoff": 180.0
        },
        {"name": "B.Tech Ocean Engineering", "cutoff": 178.0},
        {"name": "B.Tech Engineering Physics", "cutoff": 175.0},
        {
          "name": "B.Tech Naval Architecture and Ocean Engineering",
          "cutoff": 173.0
        },
      ]
    },
    {
      "name": "Anna University",
      "location": "Chennai",
      "type": "Engineering",
      "websiteUrl": "https://www.annauniv.edu/", // Added website URL
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 195.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 192.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 190.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 188.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 185.0},
        {"name": "B.E Civil Engineering", "cutoff": 182.0},
        {"name": "B.E Aeronautical Engineering", "cutoff": 180.0},
        {"name": "B.Tech Chemical Engineering", "cutoff": 178.0},
        {"name": "B.E Automobile Engineering", "cutoff": 175.0},
        {"name": "B.E Industrial Engineering", "cutoff": 172.0},
      ]
    },
    {
      "name": "SSN College of Engineering",
      "location": "Chennai",
      "type": "Engineering",
      "websiteUrl": "https://www.ssn.edu.in/", // Added website URL
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 192.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 190.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 188.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 185.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 182.0},
        {"name": "B.E Civil Engineering", "cutoff": 180.0},
        {"name": "B.E Biomedical Engineering", "cutoff": 178.0},
        {"name": "B.E Chemical Engineering", "cutoff": 175.0},
        {"name": "B.E Medical Electronics", "cutoff": 172.0},
        {"name": "B.E Civil Engineering", "cutoff": 170.0},
      ]
    },
    {
      "name": "Sairam Engineering College",
      "location": "Chennai",
      "type": "Engineering",
      "websiteUrl": "https://www.sairam.edu.in/", // Added website URL
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 180.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 178.0
        },
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 175.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 172.0},
        {"name": "B.E Civil Engineering", "cutoff": 170.0},
        {"name": "B.Tech Information Technology", "cutoff": 168.0},
        {"name": "B.E Automobile Engineering", "cutoff": 165.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 163.0},
        {"name": "B.E Production Engineering", "cutoff": 160.0},
        {"name": "B.E Civil and Structural Engineering", "cutoff": 158.0},
      ]
    },
    {
      "name": "Rajalakshmi Engineering College",
      "location": "Chennai",
      "type": "Engineering",
      "websiteUrl": "https://www.rajalakshmi.edu.in/", // Added website URL
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 183.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 180.0
        },
        {"name": "B.E Mechanical Engineering", "cutoff": 178.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 175.0},
        {"name": "B.Tech Information Technology", "cutoff": 172.0},
        {"name": "B.E Civil Engineering", "cutoff": 170.0},
        {"name": "B.E Aeronautical Engineering", "cutoff": 168.0},
        {"name": "B.E Biomedical Engineering", "cutoff": 165.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 162.0},
        {"name": "B.E Automobile Engineering", "cutoff": 160.0},
      ]
    },
    {
      "name": "Saveetha Engineering College",
      "location": "Chennai",
      "type": "Engineering",
      "websiteUrl": "https://www.saveetha.ac.in/sec",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 180.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 178.0},
        {"name": "B.Tech Information Technology", "cutoff": 175.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 172.0
        },
        {"name": "B.E Mechanical Engineering", "cutoff": 170.0},
        {"name": "B.E Civil Engineering", "cutoff": 168.0},
        {"name": "B.E Biomedical Engineering", "cutoff": 165.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 162.0},
        {"name": "B.E Aeronautical Engineering", "cutoff": 160.0},
        {"name": "B.E Agricultural Engineering", "cutoff": 158.0},
      ]
    },
    {
      "name": "Loyola-ICAM College",
      "location": "Chennai",
      "type": "Engineering",
      "websiteUrl": "https://www.licet.ac.in/",
      "courses": [
        {"name": "B.E Mechanical Engineering", "cutoff": 175.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 172.0
        },
        {"name": "B.E Civil Engineering", "cutoff": 170.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 168.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 165.0},
        {"name": "B.Tech Information Technology", "cutoff": 162.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 160.0},
        {"name": "B.E Automobile Engineering", "cutoff": 158.0},
        {"name": "B.E Production Engineering", "cutoff": 155.0},
        {"name": "B.E Manufacturing Engineering", "cutoff": 152.0},
      ]
    },
    {
      "name": "Vel Tech Rangarajan",
      "location": "Chennai",
      "type": "Engineering",
      "websiteUrl": "https://www.veltech.edu.in/",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 170.0},
        {"name": "B.Tech Information Technology", "cutoff": 168.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 165.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 162.0
        },
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 160.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 158.0},
        {"name": "B.E Civil Engineering", "cutoff": 155.0},
        {"name": "B.E Biomedical Engineering", "cutoff": 152.0},
        {"name": "B.E Aeronautical Engineering", "cutoff": 150.0},
        {"name": "B.E Automobile Engineering", "cutoff": 148.0},
      ]
    },
    {
      "name": "Hindustan Institute of Tech",
      "location": "Chennai",
      "type": "Engineering",
      "courses": [
        {"name": "B.Tech Aeronautical Engineering", "cutoff": 165.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 162.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 160.0
        },
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 158.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 155.0},
        {"name": "B.E Civil Engineering", "cutoff": 152.0},
        {"name": "B.E Automobile Engineering", "cutoff": 150.0},
        {"name": "B.Tech Information Technology", "cutoff": 148.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 145.0},
        {"name": "B.E Biomedical Engineering", "cutoff": 142.0},
      ]
    },
    {
      "name": "Jerusalem College of Engineering",
      "location": "Chennai",
      "type": "Engineering",
      "courses": [
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 160.0
        },
        {"name": "B.E Computer Science and Engineering", "cutoff": 158.0},
        {"name": "B.E Civil Engineering", "cutoff": 155.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 152.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 150.0},
        {"name": "B.Tech Information Technology", "cutoff": 148.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 145.0},
        {"name": "B.E Automobile Engineering", "cutoff": 142.0},
        {"name": "B.E Industrial Engineering", "cutoff": 140.0},
        {"name": "B.E Production Engineering", "cutoff": 138.0},
      ]
    },
    {
      "name": "Prince Shri Venkateshwara Engg College",
      "location": "Chennai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Mechanical Engineering", "cutoff": 155.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 152.0},
        {"name": "B.E Civil Engineering", "cutoff": 150.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 148.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 145.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 142.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 140.0},
        {"name": "B.E Automobile Engineering", "cutoff": 138.0},
        {"name": "B.E Industrial Engineering", "cutoff": 135.0},
        {"name": "B.E Production Engineering", "cutoff": 132.0},
      ]
    },
    {
      "name": "Jeppiaar Engineering College",
      "location": "Chennai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 160.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 158.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 155.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 152.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 150.0},
        {"name": "B.E Civil Engineering", "cutoff": 148.0},
        {"name": "B.E Automobile Engineering", "cutoff": 145.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 142.0},
        {"name": "B.E Production Engineering", "cutoff": 140.0},
        {"name": "B.E Marine Engineering", "cutoff": 138.0},
      ]
    },
    {
      "name": "DMI College of Engineering",
      "location": "Chennai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Mechanical Engineering", "cutoff": 150.0},
        {"name": "B.E Civil Engineering", "cutoff": 148.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 145.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 142.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 140.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 138.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 135.0},
        {"name": "B.E Automobile Engineering", "cutoff": 132.0},
        {"name": "B.E Industrial Engineering", "cutoff": 130.0},
        {"name": "B.E Production Engineering", "cutoff": 128.0},
      ]
    },
    {
      "name": "Meenakshi Sundararajan Engineering College",
      "location": "Chennai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 190.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 188.0
        },
        {"name": "B.E Mechanical Engineering", "cutoff": 185.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 182.0},
        {"name": "B.Tech Information Technology", "cutoff": 180.0},
        {"name": "B.E Civil Engineering", "cutoff": 178.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 175.0},
        {"name": "B.E Biomedical Engineering", "cutoff": 172.0},
        {"name": "B.E Aeronautical Engineering", "cutoff": 170.0},
        {"name": "B.E Automobile Engineering", "cutoff": 168.0},
      ]
    },

    // ---------- Engineering – Madurai ----------
    {
      "name": "Thiagarajar College of Engineering",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 195.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 192.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 190.0},
        {"name": "B.E Civil Engineering", "cutoff": 188.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 185.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 182.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 180.0},
        {"name": "B.E Automobile Engineering", "cutoff": 178.0},
        {"name": "B.E Production Engineering", "cutoff": 175.0},
        {"name": "B.E Industrial Engineering", "cutoff": 172.0},
      ]
    },
    {
      "name": "Velammal College of Engineering",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 180.0
        },
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 178.0},
        {"name": "B.Tech Information Technology", "cutoff": 175.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 172.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 170.0},
        {"name": "B.E Civil Engineering", "cutoff": 168.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 165.0},
        {"name": "B.E Automobile Engineering", "cutoff": 162.0},
        {"name": "B.E Biomedical Engineering", "cutoff": 160.0},
        {"name": "B.E Aeronautical Engineering", "cutoff": 158.0},
      ]
    },
    {
      "name": "K.L.N. College of Engineering",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 175.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 172.0
        },
        {"name": "B.E Mechanical Engineering", "cutoff": 170.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 168.0},
        {"name": "B.E Civil Engineering", "cutoff": 165.0},
        {"name": "B.Tech Information Technology", "cutoff": 162.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 160.0},
        {"name": "B.E Automobile Engineering", "cutoff": 158.0},
        {"name": "B.E Production Engineering", "cutoff": 155.0},
        {"name": "B.E Industrial Engineering", "cutoff": 152.0},
      ]
    },
    {
      "name": "SACS MAVMM Engineering College",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Civil Engineering", "cutoff": 155.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 152.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 150.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 148.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 145.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 142.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 140.0},
        {"name": "B.E Automobile Engineering", "cutoff": 138.0},
        {"name": "B.E Industrial Engineering", "cutoff": 135.0},
        {"name": "B.E Production Engineering", "cutoff": 132.0},
      ]
    },
    {
      "name": "Latha Mathavan Engineering College",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 150.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 148.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 145.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 142.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 140.0},
        {"name": "B.E Civil Engineering", "cutoff": 138.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 135.0},
        {"name": "B.E Automobile Engineering", "cutoff": 132.0},
        {"name": "B.E Industrial Engineering", "cutoff": 130.0},
        {"name": "B.E Production Engineering", "cutoff": 128.0},
      ]
    },
    {
      "name": "Madurai Institute of Engineering & Technology",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Mechanical Engineering", "cutoff": 148.0},
        {"name": "B.E Civil Engineering", "cutoff": 146.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 144.0
        },
        {"name": "B.E Computer Science and Engineering", "cutoff": 142.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 140.0},
        {"name": "B.Tech Information Technology", "cutoff": 138.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 135.0},
        {"name": "B.E Automobile Engineering", "cutoff": 132.0},
        {"name": "B.E Industrial Engineering", "cutoff": 130.0},
        {"name": "B.E Production Engineering", "cutoff": 128.0},
      ]
    },
    {
      "name": "Vaigai College of Engineering",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 148.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 145.0},
        {"name": "B.E Civil Engineering", "cutoff": 142.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 140.0
        },
        {"name": "B.E Mechanical Engineering", "cutoff": 138.0},
        {"name": "B.Tech Information Technology", "cutoff": 135.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 132.0},
        {"name": "B.E Automobile Engineering", "cutoff": 130.0},
        {"name": "B.E Industrial Engineering", "cutoff": 128.0},
        {"name": "B.E Production Engineering", "cutoff": 125.0},
      ]
    },
    {
      "name": "Rajas Institute of Technology",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Mechanical Engineering", "cutoff": 146.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 144.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 142.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 140.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 138.0},
        {"name": "B.E Civil Engineering", "cutoff": 135.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 132.0},
        {"name": "B.E Automobile Engineering", "cutoff": 130.0},
        {"name": "B.E Industrial Engineering", "cutoff": 128.0},
        {"name": "B.E Production Engineering", "cutoff": 125.0},
      ]
    },
    {
      "name": "Solamalai College of Engineering",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Civil Engineering", "cutoff": 144.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 142.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 140.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 138.0
        },
        {"name": "B.E Mechanical Engineering", "cutoff": 135.0},
        {"name": "B.Tech Information Technology", "cutoff": 132.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 130.0},
        {"name": "B.E Automobile Engineering", "cutoff": 128.0},
        {"name": "B.E Industrial Engineering", "cutoff": 125.0},
        {"name": "B.E Production Engineering", "cutoff": 122.0},
      ]
    },
    {
      "name": "SVN College of Engineering",
      "location": "Madurai",
      "type": "Engineering",
      "courses": [
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 142.0
        },
        {"name": "B.E Mechanical Engineering", "cutoff": 140.0},
        {"name": "B.E Computer Science and Engineering", "cutoff": 138.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 135.0},
        {"name": "B.E Civil Engineering", "cutoff": 132.0},
        {"name": "B.Tech Information Technology", "cutoff": 130.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 128.0},
        {"name": "B.E Automobile Engineering", "cutoff": 125.0},
        {"name": "B.E Industrial Engineering", "cutoff": 122.0},
        {"name": "B.E Production Engineering", "cutoff": 120.0},
      ]
    },

    // ---------- Arts & Science – Madurai ----------
    {
      "name": "The American College",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Computer Science", "cutoff": 125.0},
        {"name": "B.Com", "cutoff": 120.0},
        {"name": "B.A English", "cutoff": 118.0},
        {"name": "B.Sc Physics", "cutoff": 115.0},
        {"name": "B.Sc Chemistry", "cutoff": 112.0},
        {"name": "B.Sc Mathematics", "cutoff": 110.0},
        {"name": "B.A Economics", "cutoff": 108.0},
        {"name": "BBA", "cutoff": 105.0},
        {"name": "BCA", "cutoff": 102.0},
        {"name": "B.A History", "cutoff": 100.0},
      ]
    },
    {
      "name": "Lady Doak College",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Chemistry", "cutoff": 150.0},
        {"name": "B.Sc Mathematics", "cutoff": 148.0},
        {"name": "B.Com", "cutoff": 145.0},
        {"name": "B.Sc Physics", "cutoff": 142.0},
        {"name": "B.Sc Computer Science", "cutoff": 140.0},
        {"name": "BCA", "cutoff": 138.0},
        {"name": "B.A English", "cutoff": 135.0},
        {"name": "B.Sc Botany", "cutoff": 132.0},
        {"name": "B.Sc Zoology", "cutoff": 130.0},
        {"name": "BBA", "cutoff": 128.0},
      ]
    },
    {
      "name": "Thiagarajar College (Arts & Science)",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Physics", "cutoff": 175.0},
        {"name": "B.Com", "cutoff": 172.0},
        {"name": "B.Sc Chemistry", "cutoff": 170.0},
        {"name": "B.Sc Computer Science", "cutoff": 168.0},
        {"name": "BBA", "cutoff": 165.0},
        {"name": "B.Sc Mathematics", "cutoff": 162.0},
        {"name": "B.A English", "cutoff": 160.0},
        {"name": "B.A Economics", "cutoff": 158.0},
        {"name": "BCA", "cutoff": 155.0},
        {"name": "B.Sc Zoology", "cutoff": 152.0},
      ]
    },
    {
      "name": "Madura College",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Computer Science", "cutoff": 120.0},
        {"name": "BBA", "cutoff": 118.0},
        {"name": "B.Com", "cutoff": 115.0},
        {"name": "B.A English", "cutoff": 112.0},
        {"name": "B.Sc Mathematics", "cutoff": 110.0},
        {"name": "B.Sc Physics", "cutoff": 108.0},
        {"name": "B.Sc Chemistry", "cutoff": 105.0},
        {"name": "BCA", "cutoff": 102.0},
        {"name": "B.A Economics", "cutoff": 100.0},
        {"name": "B.A History", "cutoff": 98.0},
      ]
    },
    {
      "name": "Fatima College",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Mathematics", "cutoff": 165.0},
        {"name": "BCA", "cutoff": 162.0},
        {"name": "B.Com CA", "cutoff": 160.0},
        {"name": "B.Sc Computer Science", "cutoff": 158.0},
        {"name": "B.Com", "cutoff": 155.0},
        {"name": "BBA", "cutoff": 152.0},
        {"name": "B.A English", "cutoff": 150.0},
        {"name": "B.Sc Physics", "cutoff": 148.0},
        {"name": "B.Sc Chemistry", "cutoff": 145.0},
        {"name": "B.Sc Zoology", "cutoff": 142.0},
      ]
    },
    {
      "name": "Yadava College",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Computer Science", "cutoff": 155.0},
        {"name": "B.Com", "cutoff": 152.0},
        {"name": "B.A English", "cutoff": 150.0},
        {"name": "BBA", "cutoff": 148.0},
        {"name": "BCA", "cutoff": 145.0},
        {"name": "B.Sc Mathematics", "cutoff": 142.0},
        {"name": "B.Sc Physics", "cutoff": 140.0},
        {"name": "B.Sc Chemistry", "cutoff": 138.0},
        {"name": "B.A Economics", "cutoff": 135.0},
        {"name": "B.A History", "cutoff": 132.0},
      ]
    },
    {
      "name": "Sri Meenakshi Government Arts College for Women",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Physics", "cutoff": 160.0},
        {"name": "B.Sc Computer Science", "cutoff": 158.0},
        {"name": "B.Com", "cutoff": 155.0},
        {"name": "B.A English", "cutoff": 152.0},
        {"name": "BCA", "cutoff": 150.0},
        {"name": "B.Sc Mathematics", "cutoff": 148.0},
        {"name": "BBA", "cutoff": 145.0},
        {"name": "B.Sc Chemistry", "cutoff": 142.0},
        {"name": "B.Sc Botany", "cutoff": 140.0},
        {"name": "B.Sc Zoology", "cutoff": 138.0},
      ]
    },
    {
      "name": "Mannar Thirumalai Naicker College",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Computer Science", "cutoff": 152.0},
        {"name": "BBA", "cutoff": 150.0},
        {"name": "B.Com", "cutoff": 148.0},
        {"name": "BCA", "cutoff": 145.0},
        {"name": "B.Sc Mathematics", "cutoff": 142.0},
        {"name": "B.Sc Physics", "cutoff": 140.0},
        {"name": "B.A English", "cutoff": 138.0},
        {"name": "B.Sc Chemistry", "cutoff": 135.0},
        {"name": "B.A Economics", "cutoff": 132.0},
        {"name": "B.A History", "cutoff": 130.0},
      ]
    },
    {
      "name": "Easwari Engineering College",
      "location": "Chennai",
      "type": "Engineering",
      "courses": [
        {"name": "B.E Computer Science and Engineering", "cutoff": 185.0},
        {
          "name": "B.E Electronics and Communication Engineering",
          "cutoff": 182.0
        },
        {"name": "B.Tech Information Technology", "cutoff": 180.0},
        {"name": "B.E Electrical and Electronics Engineering", "cutoff": 178.0},
        {"name": "B.E Mechanical Engineering", "cutoff": 175.0},
        {"name": "B.E Civil Engineering", "cutoff": 172.0},
        {"name": "B.E Mechatronics Engineering", "cutoff": 170.0},
        {"name": "B.E Biomedical Engineering", "cutoff": 168.0},
        {"name": "B.Tech Petroleum Engineering", "cutoff": 165.0},
        {"name": "B.E Aeronautical Engineering", "cutoff": 163.0},
      ]
    },

    {
      "name": "Sourashtra College",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Mathematics", "cutoff": 152.0},
        {"name": "B.Sc Computer Science", "cutoff": 150.0},
        {"name": "B.Com", "cutoff": 148.0},
        {"name": "B.A English", "cutoff": 145.0},
        {"name": "BCA", "cutoff": 142.0},
        {"name": "BBA", "cutoff": 140.0},
        {"name": "B.Sc Physics", "cutoff": 138.0},
        {"name": "B.Sc Chemistry", "cutoff": 135.0},
        {"name": "B.A Economics", "cutoff": 132.0},
        {"name": "B.A History", "cutoff": 130.0},
      ]
    },
    {
      "name": "Nadar Mahajana Sangam S. Vellaichamy Nadar College",
      "location": "Madurai",
      "type": "Arts & Science",
      "courses": [
        {"name": "B.Sc Computer Science", "cutoff": 155.0},
        {"name": "B.Com", "cutoff": 152.0},
        {"name": "BBA", "cutoff": 150.0},
        {"name": "BCA", "cutoff": 148.0},
        {"name": "B.Sc Mathematics", "cutoff": 145.0},
        {"name": "B.Sc Physics", "cutoff": 142.0},
        {"name": "B.A English", "cutoff": 140.0},
        {"name": "B.Sc Chemistry", "cutoff": 138.0},
        {"name": "B.A Economics", "cutoff": 135.0},
        {"name": "B.A History", "cutoff": 132.0},
      ]
    },
  ];

  @override
  void dispose() {
    physicsController.dispose();
    chemistryController.dispose();
    mathsController.dispose();
    super.dispose();
  }

  void calculateCutoff() {
    // Inputs are out of 100 each. Final cutoff is out of 200.
    final double physics = double.tryParse(physicsController.text) ?? 0;
    final double chemistry = double.tryParse(chemistryController.text) ?? 0;
    final double maths = double.tryParse(mathsController.text) ?? 0;

    // Cutoff (200) = Maths + (Physics/2) + (Chemistry/2)
    final double result = maths + (physics / 2) + (chemistry / 2);

    setState(() {
      cutoff = double.parse(result.toStringAsFixed(2));
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text("Your Cutoff (out of 200) is ${result.toStringAsFixed(2)}"),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }

  void showEligibleCollegesPopup() {
    // Return early if cutoff is not yet calculated
    if (cutoff == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please calculate your cutoff first."),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // We'll create a new list of eligible colleges and the courses you qualify for.
    final List<Map<String, dynamic>> eligibleCollegesWithCourses = [];

    // Loop through each college
    for (var college in colleges) {
      final List<Map<String, dynamic>> eligibleCourses = [];

      // Loop through the courses in each college
      for (var course in college["courses"]) {
        // Check if the user's cutoff is high enough for this course
        if (cutoff! >= (course["cutoff"] as num).toDouble()) {
          eligibleCourses.add(course);
        }
      }

      // If the college has at least one eligible course, add it to our list
      if (eligibleCourses.isNotEmpty) {
        eligibleCollegesWithCourses.add({
          "name": college["name"],
          "location": college["location"],
          "type": college["type"],
          "websiteUrl": college["websiteUrl"], // Passed website URL here
          "eligibleCourses": eligibleCourses,
        });
      }
    }

    // Sort colleges by the highest course cutoff they offer
    eligibleCollegesWithCourses.sort((a, b) {
      final aMaxCutoff = (a["eligibleCourses"] as List)
          .map((c) => (c["cutoff"] as num).toDouble())
          .reduce((max, val) => max > val ? max : val);
      final bMaxCutoff = (b["eligibleCourses"] as List)
          .map((c) => (c["cutoff"] as num).toDouble())
          .reduce((max, val) => max > val ? max : val);
      return bMaxCutoff.compareTo(aMaxCutoff);
    });

    // show dialog with search & filters inside
    showDialog(
      context: context,
      builder: (context) {
        String search = "";
        String selectedType = "All";
        String selectedLocation = "All";

        return StatefulBuilder(builder: (context, setStateDialog) {
          List<Map<String, dynamic>> filtered =
              eligibleCollegesWithCourses.where((c) {
            final matchesSearch = c["name"]
                .toString()
                .toLowerCase()
                .contains(search.toLowerCase());
            final matchesType =
                selectedType == "All" || c["type"] == selectedType;
            final matchesLocation =
                selectedLocation == "All" || c["location"] == selectedLocation;
            return matchesSearch && matchesType && matchesLocation;
          }).toList();

          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Row(
              children: [
                const Expanded(
                    child: Text("Eligible Colleges",
                        style: TextStyle(fontWeight: FontWeight.bold))),
                Text(" (${filtered.length})",
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              height: 520,
              child: Column(
                children: [
                  // Search field
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Search by college name",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8)),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 0),
                    ),
                    onChanged: (v) => setStateDialog(() => search = v),
                  ),
                  const SizedBox(height: 10),

                  // Filters row
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedType,
                          items: const [
                            DropdownMenuItem(
                                value: "All", child: Text("All Types")),
                            DropdownMenuItem(
                                value: "Engineering",
                                child: Text("Engineering")),
                            DropdownMenuItem(
                                value: "Arts & Science",
                                child: Text("Arts & Science")),
                          ],
                          onChanged: (v) =>
                              setStateDialog(() => selectedType = v ?? "All"),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 12),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedLocation,
                          items: const [
                            DropdownMenuItem(
                                value: "All", child: Text("All Locations")),
                            DropdownMenuItem(
                                value: "Chennai", child: Text("Chennai")),
                            DropdownMenuItem(
                                value: "Madurai", child: Text("Madurai")),
                          ],
                          onChanged: (v) => setStateDialog(
                              () => selectedLocation = v ?? "All"),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 12),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // List
                  Expanded(
                    child: filtered.isEmpty
                        ? const Center(
                            child: Text("No colleges match your criteria."))
                        : ListView.builder(
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              final c = filtered[index];
                              final eligibleCourses =
                                  (c["eligibleCourses"] as List)
                                      .cast<Map<String, dynamic>>();

                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                elevation: 3,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  title: Text(c["name"],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600)),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 6),
                                      Text("${c["location"]} • ${c["type"]}"),
                                      const SizedBox(height: 6),
                                      const Text("Eligible Courses:",
                                          style: TextStyle(
                                              fontWeight: FontWeight.w500,
                                              color: Colors.blue)),
                                      const SizedBox(height: 4),
                                      ...eligibleCourses
                                          .map((course) => Text(
                                                "${course["name"]} (Cutoff: ${course["cutoff"]}/200)",
                                                style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Color.fromARGB(
                                                        255, 223, 175, 175)),
                                              ))
                                          .toList(),
                                    ],
                                  ),
                                  trailing: const Icon(Icons.arrow_forward_ios,
                                      size: 16),
                                  onTap: () {
                                    Navigator.of(context).pop(); // close dialog
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (_) =>
                                          CollegeDetailPage(college: c),
                                    ));
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text("Close")),
            ],
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Main UI: gradient purple background, white calculation card
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cutoff Calculator"),
        backgroundColor: const Color.fromARGB(196, 240, 239, 239),
        elevation: 0,
        leading: const Icon(Icons.calculate),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF8E2DE2)], // purple gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: Column(
              children: [
                // Intro text
                const SizedBox(height: 8),
                const Text(
                  "How to calculate",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Cutoff (out of 200) = Maths + (Physics / 2) + (Chemistry / 2)",
                  style: TextStyle(fontSize: 15, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),

                // White card for inputs
                Card(
                  color: Colors.white,
                  elevation: 12,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text("Enter your marks",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 12),

                        // Physics
                        const Align(
                            alignment: Alignment.centerLeft,
                            child: Text("Physics")),
                        const SizedBox(height: 6),
                        TextField(
                          controller: physicsController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "Enter marks out of 100",
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Chemistry
                        const Align(
                            alignment: Alignment.centerLeft,
                            child: Text("Chemistry")),
                        const SizedBox(height: 6),
                        TextField(
                          controller: chemistryController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "Enter marks out of 100",
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Maths
                        const Align(
                            alignment: Alignment.centerLeft,
                            child: Text("Maths")),
                        const SizedBox(height: 6),
                        TextField(
                          controller: mathsController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "Enter marks out of 100",
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Calculate button
                        ElevatedButton(
                          onPressed: calculateCutoff,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1A1A40),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 28, vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text("Calculate the Cutoff",
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Cutoff display + View Colleges
                if (cutoff != null)
                  Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [Color(0xFF4E54C8), Color(0xFF8E2DE2)]),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8,
                                offset: Offset(0, 4))
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text("Your Cutoff Mark",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.white70)),
                            const SizedBox(height: 8),
                            Text(cutoff!.toStringAsFixed(2),
                                style: const TextStyle(
                                    fontSize: 34,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white)),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.star, color: Colors.white),
                                const SizedBox(width: 8),
                                Text(
                                  cutoff! >= 180
                                      ? "Excellent! Top colleges available"
                                      : cutoff! >= 160
                                          ? "Done Well! Many colleges available"
                                          : "Good! Still you have better options",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 14),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: showEligibleCollegesPopup,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 192, 186, 201),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text("View Colleges",
                            style:
                                TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CollegeDetailPage extends StatelessWidget {
  final Map<String, dynamic> college;
  const CollegeDetailPage({super.key, required this.college});

  // Function to launch the URL
  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get the list of eligible courses from the passed data
    final eligibleCourses =
        (college["eligibleCourses"] as List).cast<Map<String, dynamic>>();

    // Get the website URL
    final String websiteUrl = college["websiteUrl"] as String;

    return Scaffold(
      appBar: AppBar(
        title: Text(college["name"]),
        backgroundColor: const Color(0xFF6A11CB),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(college["name"],
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(label: Text(college["location"])),
                const SizedBox(width: 8),
                Chip(label: Text(college["type"])),
              ],
            ),
            const SizedBox(height: 16),
            const Text("Eligible Courses:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            // Display only the eligible courses
            ...eligibleCourses.map((c) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_outline,
                          size: 18, color: Colors.green),
                      const SizedBox(width: 8),
                      Text("${c["name"]} (Cutoff: ${c["cutoff"]}/200)",
                          style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                )),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Back"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6A11CB),
                      foregroundColor: Colors.white),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // Launch the website URL
                    _launchUrl(websiteUrl);
                  },
                  icon: const Icon(Icons.open_in_new),
                  label: const Text("Apply"),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
