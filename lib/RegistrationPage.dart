import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:http/http.dart' as http;
import 'package:new_nextgrad_project/LoginPage.dart';
import 'package:new_nextgrad_project/OnScreen_Calculator.dart';
import 'package:new_nextgrad_project/config.dart'; // Your config file
 // ✅ Import the calculator page

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String? firstNameError;
  String? emailError;
  String? phoneError;
  String? passwordError;
  String? confirmPasswordError;

  String selectedCountryCode = '+91';
  int expectedPhoneLength = 10;
  String? phoneNumber;
  bool _isLoading = false;

  final Map<String, int> countryPhoneLengths = {
    '+91': 10,
    '+1': 10,
    '+44': 10,
    '+61': 9,
    '+81': 10,
    '+971': 9,
    '+92': 10,
  };

  /// ✅ API Call Function
  Future<void> registerUser() async {
    setState(() {
      _isLoading = true;
    });

    var regBody = {
      "firstName": _firstNameController.text,
      "lastName": _lastNameController.text,
      "email": _emailController.text,
      "password": _passwordController.text,
      "phoneNumber": selectedCountryCode + (phoneNumber ?? ''),
      "dob": _dobController.text,
    };

    try {
      var response = await http.post(
        Uri.parse(registration),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(regBody),
      );

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 201) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Registration Successful!')),
          );
          // ✅ Navigate to OnScreenCalculator
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const OnScreenCalculator()),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Registration failed: ${response.body}')),
          );
        }
      }
    } catch (e) {
      print("Error during registration API call: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Network error: $e')),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  /// ✅ Validation + API Trigger
  void validateAndSignUp() {
    setState(() {
      firstNameError = null;
      emailError = null;
      phoneError = null;
      passwordError = null;
      confirmPasswordError = null;

      bool isValid = true;

      if (_firstNameController.text.trim().length < 3) {
        firstNameError = "First name must be at least 3 characters.";
        isValid = false;
      }

      if (!_emailController.text.contains('@') || !_emailController.text.contains('.')) {
        emailError = "Please enter a valid email address.";
        isValid = false;
      }

      if (phoneNumber == null || phoneNumber!.length != expectedPhoneLength) {
        phoneError = "$expectedPhoneLength digit phone number required.";
        isValid = false;
      }

      final password = _passwordController.text;
      final bool hasUpper = password.contains(RegExp(r'[A-Z]'));
      final bool hasSpecial = password.contains(RegExp(r'[!@#\$&*~]'));
      final bool hasMinLength = password.length >= 8;

      if (!hasUpper || !hasSpecial || !hasMinLength) {
        passwordError =
            'Password must contain:\n- At least 1 uppercase letter\n- At least 1 special character (!@#\$&*~)\n- Minimum 8 characters';
        isValid = false;
      }

      if (_passwordController.text != _confirmPasswordController.text) {
        confirmPasswordError = "Passwords do not match.";
        isValid = false;
      }

      if (isValid) {
        registerUser();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E8FF),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.shade100,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      "Create Your Account",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Center(
                    child: Text(
                      "Start your journey toward the perfect college",
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: _buildField(
                          label: "First Name",
                          controller: _firstNameController,
                          errorText: firstNameError,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildField(
                          label: "Last Name",
                          controller: _lastNameController,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildDOBField(),
                  const SizedBox(height: 12),
                  _buildPhoneField(),
                  const SizedBox(height: 12),
                  _buildField(
                    label: "Email ID",
                    controller: _emailController,
                    errorText: emailError,
                  ),
                  const SizedBox(height: 12),
                  _buildField(
                    label: "Password",
                    controller: _passwordController,
                    isPassword: true,
                    errorText: passwordError,
                  ),
                  const SizedBox(height: 12),
                  _buildField(
                    label: "Confirm Password",
                    controller: _confirmPasswordController,
                    isPassword: true,
                    errorText: confirmPasswordError,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : validateAndSignUp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 120, 58, 173),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Sign Up",
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      );
                    },
                    child: const Center(
                      child: Text.rich(
                        TextSpan(
                          text: "Already have an account? ",
                          style: TextStyle(color: Colors.black54),
                          children: [
                            TextSpan(
                              text: "Login",
                              style: TextStyle(
                                color: Colors.purple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    TextEditingController? controller,
    bool isPassword = false,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: isPassword,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            errorText: errorText,
            errorMaxLines: 3,
          ),
        ),
      ],
    );
  }

  Widget _buildDOBField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Date of Birth", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)),
        const SizedBox(height: 6),
        TextField(
          controller: _dobController,
          readOnly: true,
          decoration: InputDecoration(
            hintText: 'Select DOB',
            suffixIcon: const Icon(Icons.calendar_today),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          ),
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime(2005),
              firstDate: DateTime(1980),
              lastDate: DateTime.now(),
            );
            if (pickedDate != null) {
              String formattedDate = DateFormat('dd/MM/yyyy').format(pickedDate);
              setState(() {
                _dobController.text = formattedDate;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Phone Number", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)),
        const SizedBox(height: 6),
        IntlPhoneField(
          decoration: InputDecoration(
            labelText: 'Phone Number',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            errorText: phoneError,
          ),
          initialCountryCode: 'IN',
          onChanged: (phone) {
            setState(() {
              phoneNumber = phone.number;
              selectedCountryCode = '+${phone.countryCode}';
              expectedPhoneLength = countryPhoneLengths['+${phone.countryCode}'] ?? 10;
            });
          },
        ),
      ],
    );
  }
}
