import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vblp_emp/Pages/CalendarPage.dart';
import 'package:vblp_emp/Pages/HolidaysPage.dart';
import 'package:vblp_emp/Pages/LeaveRequestPage.dart';
import 'package:vblp_emp/Pages/ProfilePage.dart';
import 'package:vblp_emp/Pages/SettingsPage.dart';
import 'package:vblp_emp/Pages/WfhRequestPage.dart';
import 'package:vblp_emp/authentication.dart';
import 'package:vblp_emp/theme.dart';
import 'employee_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class AppDrawer extends StatelessWidget {
  final String employeeId;
  final Employee? employee;

  const AppDrawer({super.key, required this.employeeId, this.employee});

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // 🔹 Clear ALL saved keys & values

    // Optionally show a message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Logged out successfully")),
    );

 Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => Authentication()),
      (route) => false,
    );  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final double drawerWidth = MediaQuery.of(context).size.width * 0.8;
    
    return Drawer(
      width: drawerWidth,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade800, Colors.blueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  backgroundImage: employee?.documents.photoUrl.isNotEmpty == true
                      ? NetworkImage(employee!.documents.photoUrl)
                      : null,
                  child: employee?.documents.photoUrl.isEmpty == true
                      ? const Icon(Icons.person, size: 40, color: Colors.blue)
                      : null,
                ),
                const SizedBox(height: 10),
                Text(
                  employee != null 
                    ? "${employee!.firstName} ${employee!.lastName}"
                    : "Employee Portal",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  employee?.email ?? "vblp@example.com",
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.user),
            title: const Text("Profile"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => ProfilePage(employee: employee),
              ));
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.gauge),
            title: const Text("Dashboard"),
            onTap: () {
              Navigator.pop(context);
             
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.calendarDays),
            title: const Text("Calendar"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => CalendarPage(employeeId: employeeId),
              ));
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.umbrellaBeach),
            title: const Text("Leave Request"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => LeaveRequestPage(employeeId: employee!.employeeId, name: employee!.firstName, email: employee!.email, designation: employee!.jobDetails.designation, Mobilenumber :employee!.phone),
              ));
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.houseLaptop),
            title: const Text("WFH Request"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => WfhRequestPage(employeeId: employee!.employeeId, name: employee!.firstName, email: employee!.email, designation: employee!.jobDetails.designation,),
              ));
            },
          ),
           ListTile(
            leading: const FaIcon(FontAwesomeIcons.calendarCheck),
            title: const Text("Holidays"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => HolidaysPage(),
              ));
            },
          ),
          const Divider(),
          ListTile(
           leading: FaIcon(
    themeProvider.isDarkMode
        ? FontAwesomeIcons.sun // 🌞 Light Mode
        : FontAwesomeIcons.moon, // 🌙 Dark Mode
  ),
            title: Text(themeProvider.isDarkMode 
                ? 'Light Mode' 
                : 'Dark Mode'),
            onTap: () {
              themeProvider.toggleTheme(!themeProvider.isDarkMode);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.gear),
            title: const Text("Settings"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => SettingsPage(),
              ));
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.rightFromBracket),
            title: const Text("Logout"),
           onTap: () => _logout(context),
          ),
        ],
      ),
    );
  }
}