import 'package:material_ui/material_ui.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter/material.dart' as m;
import 'home_page.dart';

DateTime dateOnly(DateTime d) => DateTime.utc(d.year, d.month, d.day);

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime focusedDay = DateTime.now();

  DateTime selectedDay = DateTime.now();

  final Map<DateTime, List<String>> events = {
    dateOnly(DateTime.now()): [
      '10:00 AM   Work Meeting',
      '7:00 PM   Dinner with Friends',
    ],
    DateTime.utc(2026, 12, 9): ['9:00 AM   Mobile Application MidTerm'],
    DateTime.utc(2027, 8, 17): ['Graduation Day'],
  };

  List<String> getEvents(DateTime day) {
    return events[dateOnly(day)] ?? [];
  }

  String suggestOutfit(List<String> dayEvents) {
    String all = dayEvents.join(' ');

    if (all.contains('Graduation')) {
      return 'Formal: Black Dress + Heels';
    } else if (all.contains('MidTerm') || all.contains('Meeting')) {
      return 'Smart Casual: T-Shirt + Jeans + Jacket + Shoes';
    } else {
      return 'Casual: T-Shirt + Jeans + Shoes';
    }
  }

  @override
  Widget build(BuildContext context) {
    final dayEvents = getEvents(selectedDay);

    final outfit = suggestOutfit(dayEvents);

    return Scaffold(
      appBar: AppBar(title: const Text('Calendar')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: const Color(0xFFF1DDD5),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: m.Material(
                type: m.MaterialType.transparency,
                child: TableCalendar<String>(
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2035, 12, 31),
                  focusedDay: focusedDay,

                  selectedDayPredicate: (day) => isSameDay(selectedDay, day),

                  onDaySelected: (selected, focused) {
                    setState(() {
                      selectedDay = selected;
                      focusedDay = focused;
                    });
                  },

                  onPageChanged: (focused) {
                    focusedDay = focused;
                  },

                  eventLoader: getEvents,

                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                  ),
                  calendarStyle: const CalendarStyle(
                    selectedDecoration: BoxDecoration(
                      color: Colors.brown,
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: Color(0xFFBCAAA4),
                      shape: BoxShape.circle,
                    ),
                    markerDecoration: BoxDecoration(
                      color: Colors.brown,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          Text(
            isSameDay(selectedDay, DateTime.now())
                ? "Today's Events"
                : 'Events on ${selectedDay.day}/${selectedDay.month}/${selectedDay.year}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          if (dayEvents.isEmpty)
            const Card(
              color: Color(0xFFF1DDD5),
              child: ListTile(title: Text('No events. A relaxed day!')),
            )
          else
            for (final event in dayEvents)
              Card(
                color: const Color(0xFFF1DDD5),
                child: ListTile(
                  leading: const Icon(Icons.event, color: Colors.brown),
                  title: Text(event),
                ),
              ),
          const SizedBox(height: 20),

          const Text(
            'Suggested Outfit',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Card(
            color: const Color(0xFFF1DDD5),
            child: ListTile(
              leading: const Icon(Icons.checkroom, color: Colors.brown),
              title: Text(outfit),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.pushNamed(context, '/outfit');
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigation(context),
    );
  }
}