import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vblp_emp/theme.dart';

class Holiday {
  final String name;
  final String type;
  final Color color;
  final DateTime date;

  Holiday(this.name, this.type, this.color, this.date);
}

class HolidaysPage extends StatefulWidget {
  const HolidaysPage({super.key});

  @override
  State<HolidaysPage> createState() => _HolidaysPageState();
}

class _HolidaysPageState extends State<HolidaysPage> {
  final List<Holiday> holidays2025 = [
    Holiday("New Year's Day", "National Holiday", Colors.red, DateTime(2025, 1, 1)),
    Holiday("Republic Day", "National Holiday", Colors.orange, DateTime(2025, 1, 26)),
    Holiday("Maha Shivratri", "Religious Holiday", Colors.purple, DateTime(2025, 2, 26)),
    Holiday("Holi", "Festival", Colors.pink, DateTime(2025, 3, 14)),
    Holiday("Ugadi", "Regional Holiday", Colors.green, DateTime(2025, 3, 30)),
    Holiday("Eid al-Fitr", "Religious Holiday", Colors.blue, DateTime(2025, 4, 1)),
    Holiday("Ram Navami", "Religious Holiday", Colors.orange, DateTime(2025, 4, 6)),
    Holiday("Labour Day", "National Holiday", Colors.red, DateTime(2025, 5, 1)),
    Holiday("Buddha Purnima", "Religious Holiday", Colors.yellow, DateTime(2025, 5, 12)),
    Holiday("Eid al-Adha", "Religious Holiday", Colors.green, DateTime(2025, 6, 7)),
    Holiday("Muharram", "Religious Holiday", Colors.blueGrey, DateTime(2025, 7, 7)),
    Holiday("Raksha Bandhan", "Festival", Colors.pink, DateTime(2025, 8, 7)),
    Holiday("Independence Day", "National Holiday", Colors.orange, DateTime(2025, 8, 15)),
    Holiday("Ganesh Chaturthi", "Religious Holiday", Colors.blue, DateTime(2025, 8, 26)),
    Holiday("Gandhi Jayanti", "National Holiday", Colors.green, DateTime(2025, 10, 2)),
    Holiday("Dussehra", "Festival", Colors.orange, DateTime(2025, 10, 2)),
    Holiday("Diwali", "Festival", Colors.yellow, DateTime(2025, 10, 20)),
    Holiday("Guru Nanak Jayanti", "Religious Holiday", Colors.orange, DateTime(2025, 11, 5)),
    Holiday("Christmas", "Religious Holiday", Colors.red, DateTime(2025, 12, 25)),
  ];

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final themeProvider = Provider.of<ThemeProvider>(context);
final isDarkMode = themeProvider.isDarkMode;
    // Completed holidays
    final completed = holidays2025.where((h) => h.date.isBefore(today)).toList();

    // Upcoming holidays
    final upcoming = holidays2025.where((h) => h.date.isAfter(today)).toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    // Nearest holiday
    final nextHoliday = upcoming.isNotEmpty ? upcoming.first : null;

    // Remaining holidays after the nearest one
    final remaining = upcoming.length > 1 ? upcoming.sublist(1) : [];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Holidays 2025"),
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
      ),
      body: ListView(
        children: [
          // Completed Holidays
          if (completed.isNotEmpty) ...[
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("✅ Completed Holidays",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            ...completed.map((holiday) => Card(
                  color: holiday.color.withOpacity(0.1),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: holiday.color,
                      child: Text("${holiday.date.day}",
                          style: const TextStyle(color: Colors.white)),
                    ),
                    title: Text(holiday.name),
                    subtitle: Text(
                        "${holiday.type} • ${holiday.date.day}-${holiday.date.month}-${holiday.date.year}"),
                    trailing: const Text("✅ Completed",
                        style: TextStyle(color: Colors.grey)),
                  ),
                )),
          ],

          // Nearest Upcoming Holiday
          if (nextHoliday != null) ...[
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("🔔 Upcoming Holiday",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            Card(
              color: nextHoliday.color.withOpacity(0.1),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: nextHoliday.color,
                  child: Text("${nextHoliday.date.day}",
                      style: const TextStyle(color: Colors.white)),
                ),
                title: Text(nextHoliday.name),
                subtitle: Text(
                    "${nextHoliday.type} • ${nextHoliday.date.day}-${nextHoliday.date.month}-${nextHoliday.date.year}"),
                trailing: const Text("🔔 Upcoming",
                    style: TextStyle(color: Colors.green)),
              ),
            ),
          ],

          // Remaining Holidays
          if (remaining.isNotEmpty) ...[
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("📅 Remaining Holidays",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            ...remaining.map((holiday) => Card(
                  color: holiday.color.withOpacity(0.1),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: holiday.color,
                      child: Text("${holiday.date.day}",
                          style: const TextStyle(color: Colors.white)),
                    ),
                    title: Text(holiday.name),
                    subtitle: Text(
                        "${holiday.type} • ${holiday.date.day}-${holiday.date.month}-${holiday.date.year}"),
                  ),
                )),
          ],
        ],
      ),
    );
  }
}
