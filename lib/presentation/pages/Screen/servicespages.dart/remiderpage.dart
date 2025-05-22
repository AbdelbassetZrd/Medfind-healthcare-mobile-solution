import 'package:flutter/material.dart';
import 'package:medifind/static/color.dart';
import 'package:table_calendar/table_calendar.dart';

class DoctorCalendarPage extends StatefulWidget {
  @override
  _DoctorCalendarPageState createState() => _DoctorCalendarPageState();
}

class _DoctorCalendarPageState extends State<DoctorCalendarPage> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<DateTime, List<String>> _appointments = {};

  List<String> _getEventsForDay(DateTime day) {
    return _appointments[DateTime(day.year, day.month, day.day)] ?? [];
  }

  void _addAppointment(String title) {
    final date =
        DateTime(_selectedDay!.year, _selectedDay!.month, _selectedDay!.day);
    if (_appointments[date] == null) {
      _appointments[date] = [];
    }
    _appointments[date]!.add(title);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final horizontalPadding = size.width * 0.04; // 4% of screen width
    final verticalPadding = size.height * 0.02; // 2% of screen height

    return Scaffold(
      backgroundColor: AppColor.color1,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.color6,
        title: Text(
          "Doctor Appointments",
          style: TextStyle(
            fontFamily: "Gilroy-Bold",
            fontSize: size.width * 0.05, // Responsive font size
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
            ),
            child: Material(
              elevation: 4,
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.all(size.width * 0.04),
                child: TableCalendar(
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _focusedDay,
                  calendarFormat: _calendarFormat,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  calendarStyle: CalendarStyle(
                    defaultTextStyle: TextStyle(color: Colors.black),
                    weekendTextStyle: TextStyle(color: Colors.black),
                    selectedTextStyle: TextStyle(color: Colors.white),
                    selectedDecoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    todayTextStyle: TextStyle(color: Colors.white),
                    todayDecoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    outsideTextStyle: TextStyle(color: Colors.grey),
                    outsideDaysVisible: false,
                  ),
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: TextStyle(
                      fontSize: size.width * 0.045,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.01),
          ElevatedButton(
            onPressed: _selectedDay == null
                ? null
                : () async {
                    final title = await showDialog<String>(
                      context: context,
                      builder: (context) => AddAppointmentDialog(),
                    );
                    if (title != null && title.trim().isNotEmpty) {
                      _addAppointment(title);
                    }
                  },
            child: Text(
              "Add Appointment",
              style: TextStyle(
                fontSize: size.width * 0.045,
                fontFamily: "Gilroy-Bold",
                color: AppColor.color6,
              ),
            ),
          ),
          SizedBox(height: size.height * 0.01),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: (_appointments.entries
                        .where((entry) => entry.value.isNotEmpty)
                        .toList()
                      ..sort((a, b) => a.key.compareTo(b.key)))
                    .map<Widget>((entry) {
                  final date = entry.key;
                  final formattedDate =
                      "${date.day}/${date.month}/${date.year}";

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding,
                          vertical: verticalPadding / 2,
                        ),
                        child: Text(
                          formattedDate,
                          style: TextStyle(
                            color: AppColor.color6,
                            fontWeight: FontWeight.bold,
                            fontSize: size.width * 0.04,
                          ),
                        ),
                      ),
                      ...entry.value.map(
                        (title) => ListTile(
                          leading:
                              Icon(Icons.event_note, color: AppColor.color6),
                          title: Text(
                            title,
                            style: TextStyle(
                              fontSize: size.width * 0.035,
                              color: Colors.white,
                            ),
                          ),
                          subtitle: Text(
                            "Appointment on $formattedDate",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: size.width * 0.03,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AddAppointmentDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return AlertDialog(
      title: Text(
        "Add Appointment",
        style: TextStyle(
          fontSize: 20,
          fontFamily: "Gilroy-Bold",
          color: AppColor.color6,
        ),
      ),
      content: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: "Doctor appointment note"),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            "Cancel",
            style: TextStyle(
              fontSize: 15,
              fontFamily: "Gilroy-Bold",
              color: AppColor.color6,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, controller.text),
          child: Text(
            "Save",
            style: TextStyle(
              fontSize: 15,
              fontFamily: "Gilroy-Bold",
              color: AppColor.color6,
            ),
          ),
        ),
      ],
    );
  }
}
