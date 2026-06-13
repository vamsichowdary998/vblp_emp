import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:vblp_emp/theme.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarPage extends StatefulWidget {
  final String employeeId;

  const CalendarPage({super.key, required this.employeeId});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;

 
 
   
   
  final Map<DateTime, List<Holiday>> _holidays = {
  // 2025 Holidays (approximate dates - some may vary)

  DateTime(2025, 1, 1): [
    Holiday('New Year\'s Day', 'National Holiday', Colors.red),
  ],
  DateTime(2025, 1, 14): [
    Holiday('Makar Sankranti / Pongal', 'Festival', Colors.orange),
  ],
  DateTime(2025, 1, 26): [
    Holiday('Republic Day', 'National Holiday', Colors.green),
  ],
  DateTime(2025, 2, 26): [
    Holiday('Maha Shivratri', 'Religious Holiday', Colors.purple),
  ],
  DateTime(2025, 3, 14): [
    Holiday('Holi', 'Festival', Colors.pink),
  ],
  DateTime(2025, 3, 30): [
    Holiday('Ram Navami', 'Religious Holiday', Colors.orange),
  ],
  DateTime(2025, 4, 6): [
    Holiday('Mahavir Jayanti', 'Religious Holiday', Colors.blue),
  ],
  DateTime(2025, 4, 14): [
    Holiday('Ambedkar Jayanti', 'National Holiday', Colors.teal),
  ],
  DateTime(2025, 4, 18): [
    Holiday('Good Friday', 'Religious Holiday', Colors.brown),
  ],
  DateTime(2025, 5, 1): [
    Holiday('Labour Day', 'National Holiday', Colors.red),
  ],
  DateTime(2025, 5, 12): [
    Holiday('Buddha Purnima', 'Religious Holiday', Colors.yellow),
  ],
  DateTime(2025, 6, 6): [
    Holiday('Eid al-Adha (Bakrid)', 'Religious Holiday', Colors.green),
  ],
  DateTime(2025, 6, 27): [
    Holiday('Muharram', 'Religious Holiday', Colors.blueGrey),
  ],
  DateTime(2025, 8, 7): [
    Holiday('Raksha Bandhan', 'Festival', Colors.pink),
  ],
  DateTime(2025, 8, 15): [
    Holiday('Independence Day', 'National Holiday', Colors.orange),
  ],
  DateTime(2025, 8, 16): [
    Holiday('Janmashtami', 'Religious Holiday', Colors.indigo),
  ],
  DateTime(2025, 8, 27): [
    Holiday('Ganesh Chaturthi', 'Religious Holiday', Colors.blue),
  ],
  DateTime(2025, 10, 2): [
    Holiday('Gandhi Jayanti', 'National Holiday', Colors.green),
    Holiday('Durga Ashtami', 'Festival', Colors.deepOrange),
  ],
  DateTime(2025, 10, 3): [
    Holiday('Maha Navami', 'Festival', Colors.orange),
  ],
  DateTime(2025, 10, 4): [
    Holiday('Dussehra', 'Festival', Colors.redAccent),
  ],
  DateTime(2025, 10, 20): [
    Holiday('Diwali', 'Festival', Colors.yellow),
  ],
  DateTime(2025, 10, 21): [
    Holiday('Govardhan Puja', 'Festival', Colors.deepPurple),
  ],
  DateTime(2025, 10, 22): [
    Holiday('Bhai Dooj', 'Festival', Colors.pinkAccent),
  ],
  DateTime(2025, 11, 5): [
    Holiday('Guru Nanak Jayanti', 'Religious Holiday', Colors.orange),
  ],
  DateTime(2025, 12, 25): [
    Holiday('Christmas', 'Religious Holiday', Colors.red),
  ],
};


  // Daily standup meetings
  final Map<DateTime, List<Meeting>> _dailyMeetings = {};
  

  @override
  void initState() {
    super.initState();
    _initializeDailyMeetings();
  }

  void _initializeDailyMeetings() {
    final now = DateTime.now();
    final startDate = DateTime(2024, 1, 1);
    final endDate = DateTime(2025, 12, 31); // Extend to end of 2025
    
    DateTime currentDate = startDate;
    while (currentDate.isBefore(endDate) || currentDate.isAtSameMomentAs(endDate)) {
      // Skip weekends (Saturday = 6, Sunday = 7)
      if (currentDate.weekday != DateTime.saturday && currentDate.weekday != DateTime.sunday) {
        _dailyMeetings[currentDate] = [
          Meeting('Daily Standup', '10:00 AM - Team Meeting', Colors.blue),
        ];
      }
      currentDate = currentDate.add(const Duration(days: 1));
    }
  }

  List<dynamic> _getEventsForDay(DateTime day) {
    final formattedDay = DateTime(day.year, day.month, day.day);
    final holidays = _holidays[formattedDay] ?? [];
   
    
    return [...holidays,];
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.isDarkMode;
    final events = _selectedDay != null ? _getEventsForDay(_selectedDay!) : [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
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
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TableCalendar(
                firstDay: DateTime(2024, 1, 1),
                lastDay: DateTime(2025, 12, 31), // Extend to end of 2025
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                onPageChanged: (focusedDay) {
                  setState(() {
                    _focusedDay = focusedDay;
                  });
                },
                calendarFormat: _calendarFormat,
                onFormatChanged: (format) {
                  setState(() {
                    _calendarFormat = format;
                  });
                },
                eventLoader: _getEventsForDay,
                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: Colors.blue.shade600,
                    shape: BoxShape.circle,
                  ),
                  markerDecoration: BoxDecoration(
                    color: Colors.blue.shade400,
                    shape: BoxShape.circle,
                  ),
                  markersAlignment: Alignment.bottomCenter,
                  markersMaxCount: 3,
                  outsideDaysVisible: false,
                ),
                headerStyle: HeaderStyle(
                  formatButtonVisible: true,
                  formatButtonShowsNext: false,
                  formatButtonDecoration: BoxDecoration(
                    color: Colors.blue.shade600,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  formatButtonTextStyle: const TextStyle(color: Colors.white),
                  titleCentered: true,
                  titleTextStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white70 : Colors.black87,
                  ),
                  weekendStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.red.shade300 : Colors.red,
                  ),
                ),
                calendarBuilders: CalendarBuilders(
                  markerBuilder: (context, date, events) {
                    if (events.isNotEmpty) {
                      return Positioned(
                        right: 1,
                        bottom: 1,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: _getMarkerColor(events),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              events.length.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return null;
                  },
                ),
              ),
            ),
          ),

          // Selected Day Header
          if (_selectedDay != null)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey.shade800 : Colors.blue.shade50,
                border: Border(
                  bottom: BorderSide(
                    color: isDarkMode ? Colors.grey.shade700 : Colors.blue.shade100,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_today, size: 18, color: Colors.blue.shade600),
                  const SizedBox(width: 8),
                  Text(
                    '${_selectedDay!.day} ${_getMonthName(_selectedDay!.month)} ${_selectedDay!.year}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.blue.shade800,
                    ),
                  ),
                ],
              ),
            ),

          // Events List
          Expanded(
            child: events.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.event_note, size: 64, color: Colors.grey.shade400),
                        const SizedBox(height: 16),
                        Text(
                          _selectedDay == null
                              ? 'Select a date to view events'
                              : 'No events scheduled',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: events.length,
                    itemBuilder: (context, index) {
                      final event = events[index];
                      return _buildEventCard(event, isDarkMode);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Color _getMarkerColor(List<dynamic> events) {
    if (events.any((event) => event is Holiday)) {
      return Colors.red.shade400;
    } 
    return Colors.transparent;
  }

  Widget _buildEventCard(dynamic event, bool isDarkMode) {
    if (event is Holiday) {
      return _buildHolidayCard(event, isDarkMode);
    } else if (event is Meeting) {
      return _buildMeetingCard(event, isDarkMode);
    }
    return Container();
  }

  Widget _buildHolidayCard(Holiday holiday, bool isDarkMode) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: isDarkMode ? Colors.grey.shade800 : Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: holiday.color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.celebration, color: holiday.color),
        ),
        title: Text(
          holiday.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
        subtitle: Text(
          holiday.description,
          style: TextStyle(
            color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: holiday.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            'Holiday',
            style: TextStyle(
              color: holiday.color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMeetingCard(Meeting meeting, bool isDarkMode) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: isDarkMode ? Colors.grey.shade800 : Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: meeting.color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.groups, color: meeting.color),
        ),
        title: Text(
          meeting.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
        subtitle: Text(
          meeting.time,
          style: TextStyle(
            color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: meeting.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            'Meeting',
            style: TextStyle(
              color: meeting.color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }
}

class Holiday {
  final String title;
  final String description;
  final Color color;

  Holiday(this.title, this.description, this.color);
}

class Meeting {
  final String title;
  final String time;
  final Color color;

  Meeting(this.title, this.time, this.color);
}