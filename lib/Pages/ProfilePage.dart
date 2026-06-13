import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:vblp_emp/employee_model.dart';
import 'package:vblp_emp/theme.dart';


class ProfilePage extends StatelessWidget {
  final Employee? employee;

  const ProfilePage({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon:  FaIcon(
    themeProvider.isDarkMode
        ? FontAwesomeIcons.sun // 🌞 Light Mode
        : FontAwesomeIcons.moon, // 🌙 Dark Mode
  ),
            onPressed: () {
              themeProvider.toggleTheme(!themeProvider.isDarkMode);
            },
          ),
        ],
      ),
      body: employee == null 
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Profile content similar to your home page
                  _buildProfileHeader(employee!),
                  const SizedBox(height: 20),
                  _buildPersonalInfo(employee!),
                ],
              ),
            ),
    );
  }

  Widget _buildProfileHeader(Employee employee) {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.blue.shade100,
            backgroundImage: employee.documents.photoUrl.isNotEmpty
                ? NetworkImage(employee.documents.photoUrl)
                : null,
            child: employee.documents.photoUrl.isEmpty
                ? const Icon(Icons.person, size: 60, color: Colors.blue)
                : null,
          ),
          const SizedBox(height: 16),
          Text(
            '${employee.firstName} ${employee.lastName}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            employee.jobDetails.designation,
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfo(Employee employee) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Personal Information', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildInfoRow('Email', employee.email, Icons.email),
            _buildInfoRow('Phone', employee.phone, Icons.phone),
            _buildInfoRow('Gender', employee.gender, Icons.person),
            _buildInfoRow('Date of Birth', '${employee.dob.day}/${employee.dob.month}/${employee.dob.year}', Icons.cake),
            _buildInfoRow('Aadhaar', employee.adhaar, Icons.badge),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                Text(value, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}