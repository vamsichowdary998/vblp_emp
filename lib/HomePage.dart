import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:vblp_emp/appDrawer.dart';
import 'package:vblp_emp/theme.dart';
import 'dart:ui';
import 'employee_provider.dart';
import 'employee_model.dart';

class HomePage extends StatefulWidget {
  final String employeeId;

  const HomePage({super.key, required this.employeeId});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<EmployeeProvider>(context, listen: false)
          .fetchEmployeeDetails(widget.employeeId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final employeeProvider = Provider.of<EmployeeProvider>(context);
    final isDarkMode = themeProvider.isDarkMode;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to VBLP'),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDarkMode
                  ? [Colors.blue.shade900, Colors.blue.shade700]
                  : [Colors.blue.shade800, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon:  FaIcon(
    themeProvider.isDarkMode
        ? FontAwesomeIcons.sun // 🌞 Light Mode
        : FontAwesomeIcons.moon, // 🌙 Dark Mode
  ),
            onPressed: () {
              themeProvider.toggleTheme(!isDarkMode);
            },
          ),
        ],
      ),

      drawer: AppDrawer(
        employeeId: widget.employeeId,
        employee: employeeProvider.employee,
      ),

      body: Consumer<EmployeeProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return _buildLoadingState();
          }

          if (provider.error.isNotEmpty) {
            return _buildErrorState(provider);
          }

          if (provider.employee == null) {
            return _buildNoDataState();
          }

          final employee = provider.employee!;
          return _buildEmployeeDetails(employee, isDarkMode);
        },
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(Colors.blue.shade600),
          ),
          const SizedBox(height: 20),
          const Text('Loading your profile...',
              style: TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildErrorState(EmployeeProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
            const SizedBox(height: 20),
            Text(
              'Oops! Something went wrong',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.red.shade400),
            ),
            const SizedBox(height: 10),
            Text(
              provider.error,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => provider.fetchEmployeeDetails(widget.employeeId),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Try Again',
                  style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoDataState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person_off, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 20),
          const Text('No employee data found',
              style: TextStyle(fontSize: 18, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildEmployeeDetails(Employee employee, bool isDarkMode) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProfileHeader(employee, isDarkMode),
          const SizedBox(height: 24),

          _buildSectionTitle("Personal Information", isDarkMode),
          _buildGlassCard([
            _buildInfoItem('Email', employee.email, Icons.email, isDarkMode),
            _buildInfoItem('Phone', employee.phone, Icons.phone, isDarkMode),
            _buildInfoItem('Gender', employee.gender, Icons.person, isDarkMode),
            _buildInfoItem(
                'Date of Birth',
                '${employee.dob.day}/${employee.dob.month}/${employee.dob.year}',
                Icons.cake,
                isDarkMode),
            _buildInfoItem('Marital Status', employee.maritalStatus,
                Icons.family_restroom, isDarkMode),
            _buildInfoItem('Aadhaar', employee.adhaar, Icons.badge, isDarkMode),
          ], isDarkMode),
          const SizedBox(height: 20),

          _buildSectionTitle("Address", isDarkMode),
          _buildGlassCard([
            _buildInfoItem('Street', employee.address.street,
                Icons.location_on_outlined, isDarkMode),
            _buildInfoItem('City', employee.address.city,
                Icons.location_city_outlined, isDarkMode),
            _buildInfoItem(
                'State', employee.address.state, Icons.map_outlined, isDarkMode),
            _buildInfoItem(
                'Country', employee.address.country, Icons.public, isDarkMode),
            _buildInfoItem('Postal Code', employee.address.postalCode,
                Icons.markunread_mailbox_outlined, isDarkMode),
          ], isDarkMode),
          const SizedBox(height: 20),

          _buildSectionTitle("Job Details", isDarkMode),
          _buildGlassCard([
            _buildInfoItem('Employee ID', employee.jobDetails.employeeId,
                Icons.badge, isDarkMode),
            _buildInfoItem('Department', employee.jobDetails.department,
                Icons.business_center, isDarkMode),
            _buildInfoItem('Designation', employee.jobDetails.designation,
                Icons.work_outline, isDarkMode),
            _buildInfoItem(
                'Date of Joining',
                '${employee.jobDetails.dateOfJoining.day}/${employee.jobDetails.dateOfJoining.month}/${employee.jobDetails.dateOfJoining.year}',
                Icons.calendar_today,
                isDarkMode),
            _buildInfoItem('Employment Type', employee.jobDetails.employmentType,
                Icons.work_history, isDarkMode),
          ], isDarkMode),
          const SizedBox(height: 20),

          _buildSectionTitle("Emergency Contact", isDarkMode),
          _buildGlassCard([
            _buildInfoItem('Name', employee.emergencyContact.name,
                Icons.person_outline, isDarkMode),
            _buildInfoItem('Relation', employee.emergencyContact.relation,
                Icons.people_alt, isDarkMode),
            _buildInfoItem('Phone', employee.emergencyContact.phone,
                Icons.phone_android, isDarkMode),
            _buildInfoItem('Email', employee.emergencyContact.email,
                Icons.email_outlined, isDarkMode),
          ], isDarkMode),
          const SizedBox(height: 20),

          _buildSectionTitle("Education", isDarkMode),
          ...employee.education
              .map((edu) => _buildEducationCard(edu, isDarkMode))
              .toList(),
          const SizedBox(height: 20),

          _buildSectionTitle("Skills", isDarkMode),
          _buildSkillsChips(employee.skills, isDarkMode),
          const SizedBox(height: 20),

          _buildSectionTitle("Current Status", isDarkMode),
          _buildStatusCard(employee, isDarkMode),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(Employee employee, bool isDarkMode) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDarkMode
              ? [Colors.blue.shade900, Colors.blue.shade700]
              : [Colors.blue.shade800, Colors.blueAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: Icon(Icons.work_outline,
                size: 120, color: Colors.white.withOpacity(0.1)),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white,
                    backgroundImage: employee.documents.photoUrl.isNotEmpty
                        ? NetworkImage(employee.documents.photoUrl)
                        : null,
                    child: employee.documents.photoUrl.isEmpty
                        ? Icon(Icons.person, size: 50, color: Colors.blue.shade600)
                        : null,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${employee.firstName} ${employee.lastName}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              blurRadius: 4,
                              color: Colors.black26,
                              offset: Offset(1, 1),
                            ),
                          ],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        employee.jobDetails.designation,
                        style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        employee.jobDetails.department,
                        style: TextStyle(
                            fontSize: 14, color: Colors.white.withOpacity(0.8)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            height: 24,
            width: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade600, Colors.blue.shade400],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassCard(List<Widget> children, bool isDarkMode) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.grey.shade800.withOpacity(0.8)
            : Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(
          color: isDarkMode
              ? Colors.grey.shade700
              : Colors.white.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 20, color: Colors.blue.shade600),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationCard(Education edu, bool isDarkMode) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey.shade800 : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.school, color: Colors.blue.shade600),
        ),
        title: Text(
          edu.degree,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(edu.institution,
                style: TextStyle(color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600)),
            const SizedBox(height: 4),
            Text('${edu.startYear} - ${edu.endYear} | Grade: ${edu.grade}',
                style: TextStyle(color: isDarkMode ? Colors.grey.shade500 : Colors.grey.shade700)),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsChips(List<String> skills, bool isDarkMode) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: skills.map((skill) {
        return Chip(
          label: Text(
            skill,
            style: TextStyle(
              color: Colors.blue.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          backgroundColor: isDarkMode
              ? Colors.blue.shade100.withOpacity(0.2)
              : Colors.blue.shade50,
          side: BorderSide(color: Colors.blue.shade300.withOpacity(0.5)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        );
      }).toList(),
    );
  }

  Widget _buildStatusCard(Employee e, bool isDarkMode) {
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.grey.shade800 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Status:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: e.isLoggedIn ? Colors.green.shade100 : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    e.isLoggedIn ? 'Online' : 'Offline',
                    style: TextStyle(
                      color: e.isLoggedIn ? Colors.green.shade800 : Colors.grey.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (e.loginTime != null)
              _buildStatusItem('Login Time',
                  '${e.loginTime!.hour}:${e.loginTime!.minute}', Icons.login, isDarkMode),
            if (e.logoutTime != null)
              _buildStatusItem('Logout Time',
                  '${e.logoutTime!.hour}:${e.logoutTime!.minute}', Icons.logout, isDarkMode),
            _buildStatusItem('Total Time Spent',
                '${e.totalTimeSpent.toStringAsFixed(2)} hours', Icons.timer, isDarkMode),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(String label, String value, IconData icon, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blue.shade600),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}