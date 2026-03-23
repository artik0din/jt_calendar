import 'package:flutter/material.dart';
import 'package:jt_calendar/jt_calendar.dart';

void main() {
  runApp(const JTCalendarExampleApp());
}

/// Example app demonstrating jt_calendar features.
class JTCalendarExampleApp extends StatelessWidget {
  /// Creates the example app.
  const JTCalendarExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JT Calendar Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const CalendarDemoPage(),
    );
  }
}

/// Main demo page showcasing the calendar widget.
class CalendarDemoPage extends StatefulWidget {
  /// Creates the demo page.
  const CalendarDemoPage({super.key});

  @override
  State<CalendarDemoPage> createState() => _CalendarDemoPageState();
}

class _CalendarDemoPageState extends State<CalendarDemoPage> {
  late final CalendarController _controller;
  String _selectedInfo = 'No date selected';

  @override
  void initState() {
    super.initState();
    _controller = CalendarController(
      events: {
        DateTime.now(): [
          const CalendarEvent(color: Colors.red, label: 'Meeting'),
          const CalendarEvent(color: Colors.blue, label: 'Lunch'),
        ],
        DateTime.now().add(const Duration(days: 2)): [
          const CalendarEvent(color: Colors.green, label: 'Workout'),
        ],
        DateTime.now().add(const Duration(days: 5)): [
          const CalendarEvent(color: Colors.orange, label: 'Birthday'),
          const CalendarEvent(color: Colors.purple, label: 'Concert'),
          const CalendarEvent(color: Colors.teal, label: 'Dinner'),
        ],
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JT Calendar Demo'),
        actions: <Widget>[
          IconButton(
            icon: Icon(
              _controller.calendarMode == CalendarMode.month
                  ? Icons.view_week
                  : Icons.calendar_view_month,
            ),
            onPressed: () {
              setState(() => _controller.toggleMode());
            },
            tooltip: 'Toggle view',
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          JTCalendar(
            controller: _controller,
            onDateSelected: (DateTime date) {
              setState(() {
                _selectedInfo =
                    'Selected: ${date.day}/${date.month}/${date.year}';
              });
            },
            onPageChanged: (DateTime date) {
              setState(() {});
            },
            startDate: DateTime(2020),
            endDate: DateTime(2030, 12, 31),
            theme: const CalendarTheme(
              selectedColor: Colors.blue,
              todayColor: Colors.red,
              dotColor: Colors.blue,
            ),
            locale: 'en_US',
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              _selectedInfo,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          _buildSelectionModeChips(),
          const SizedBox(height: 16),
          _buildEventsList(),
        ],
      ),
    );
  }

  Widget _buildSelectionModeChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: SelectionMode.values.map((SelectionMode mode) {
          final bool isActive = _controller.selectionMode == mode;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(mode.name),
              selected: isActive,
              onSelected: (bool selected) {
                if (selected) {
                  setState(() => _controller.setSelectionMode(mode));
                }
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEventsList() {
    final List<CalendarEvent> events =
        _controller.eventsFor(_controller.focusedDate);
    if (events.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text('No events for this date'),
      );
    }
    return Expanded(
      child: ListView.builder(
        itemCount: events.length,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemBuilder: (BuildContext context, int index) {
          final CalendarEvent event = events[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: event.color ?? Colors.blue,
              radius: 8,
            ),
            title: Text(event.label ?? 'Event ${index + 1}'),
          );
        },
      ),
    );
  }
}
