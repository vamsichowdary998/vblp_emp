import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:vblp_emp/HomePage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authentication extends StatefulWidget {
  const Authentication({super.key});

  @override
  State<Authentication> createState() => _AuthenticationState();
}

class _AuthenticationState extends State<Authentication> {
  final TextEditingController _employeeIdController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String? _errorMessage;
Future<void> _authenticateEmployee() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() {
    _isLoading = true;
    _errorMessage = null;
  });

  try {
    final response = await http.post(
      Uri.parse('https://api.vblp-outsourcing.com/employeeLogin'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'employeeId': _employeeIdController.text}),
    ).timeout(const Duration(seconds: 30));

    print(response.body);

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);

      final String employeeId = responseData['employee']['id'];

      if (employeeId != null) {
         final prefs = await SharedPreferences.getInstance();
        await prefs.setString('employeeId', employeeId);
        _navigateToHomePage(employeeId);
      } else {
        setState(() {
          _errorMessage = 'Invalid response: employeeId missing';
        });
      }
    } else {
      setState(() {
        _errorMessage = 'Server error: ${response.statusCode}';
      });
    }
  } on http.ClientException catch (e) {
    setState(() {
      _errorMessage = 'Network error: ${e.message}';
    });
  } on TimeoutException {
    setState(() {
      _errorMessage = 'Request timeout. Please try again.';
    });
  } catch (e) {
    setState(() {
      _errorMessage = 'An unexpected error occurred: $e';
    });
  } finally {
    setState(() {
      _isLoading = false;
    });
  }
}

  void _navigateToHomePage(responseData) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => HomePage(employeeId:  responseData,),
      ),
    );
  }

  void _showSuccessDialog(Map<String, dynamic> responseData) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Success', style: TextStyle(color: Colors.green)),
          content: const Text('Authentication successful!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _navigateToHomePage(responseData);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _clearError() {
    if (_errorMessage != null) {
      setState(() {
        _errorMessage = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.width * 0.3),
                    // Company logo
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        color: Colors.transparent,
                        child: Image.asset("assets/Primary@2x.png"),
                      ),
                    ),
                    
                    const SizedBox(height: 40),
                    
                    // Authentication card
                    Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purple.withOpacity(0.1),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text(
                              "Verify Your Identity",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF275098),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "Enter Your EMPLOYEE ID to access your profile",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            
                            const SizedBox(height: 28),
                            
                            // Error message
                            if (_errorMessage != null)
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.red[50],
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.red[200]!),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.error_outline, color: Colors.red),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _errorMessage!,
                                        style: const TextStyle(color: Colors.red),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.close, size: 16),
                                      onPressed: _clearError,
                                    ),
                                  ],
                                ),
                              ),
                            
                            if (_errorMessage != null) const SizedBox(height: 16),
                            
                            // Form with TextField
                            Form(
                              key: _formKey,
                              child: TextFormField(
                                controller: _employeeIdController,
                                decoration: _inputDecoration("Employee ID", Icons.badge),
                                keyboardType: TextInputType.text,
                                onChanged: (_) => _clearError(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your Employee ID';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            
                            const SizedBox(height: 32),
                            
                            // Gradient Button
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _authenticateEmployee,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: EdgeInsets.zero,
                                  disabledBackgroundColor: Colors.grey[300],
                                ),
                                child: _isLoading
                                    ? const CircularProgressIndicator(color: Colors.white)
                                    : Ink(
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [Color.fromARGB(255, 8, 116, 65), Color.fromARGB(255, 9, 225, 175)],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Container(
                                          alignment: Alignment.center,
                                          child: const Text(
                                            "VERIFY & CONTINUE",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    SizedBox(height: MediaQuery.of(context).size.width * 0.47),
                    
                    Text(
                      "Having trouble signing in? Contact IT Support",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Loading overlay
          if (_isLoading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  // Input Decoration method
  InputDecoration _inputDecoration(String hintText, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF275098), width: 2),
      ),
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.grey.shade400),
      prefixIcon: Icon(icon, color: Colors.grey.shade500),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
      ),
    );
  }
}