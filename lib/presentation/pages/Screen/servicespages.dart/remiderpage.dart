import 'package:flutter/material.dart';
import 'package:medifind/static/color.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class DoctorCalendarPage extends StatefulWidget {
  @override
  _DoctorCalendarPageState createState() => _DoctorCalendarPageState();
}

class _DoctorCalendarPageState extends State<DoctorCalendarPage> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  late Box _appointmentsBox;
  Map<DateTime, List<String>> _appointments = {};

  @override
  void initState() {
    super.initState();
    _appointmentsBox = Hive.box('appointmentsBox');
    _loadAppointmentsFromHive();
  }

  void _loadAppointmentsFromHive() {
    final Map<String, dynamic> rawMap =
        Map<String, dynamic>.from(_appointmentsBox.toMap());
    setState(() {
      _appointments = rawMap.map((key, value) {
        final dateParts = key.split('-');
        final date = DateTime(
          int.parse(dateParts[0]),
          int.parse(dateParts[1]),
          int.parse(dateParts[2]),
        );
        return MapEntry(date, List<String>.from(value));
      });
    });
  }

  List<String> _getEventsForDay(DateTime day) {
    final dateKey = DateTime(day.year, day.month, day.day);
    return _appointments[dateKey] ?? [];
  }

  void _addAppointment(String title) {
    final date = DateTime(
      _selectedDay!.year,
      _selectedDay!.month,
      _selectedDay!.day,
    );
    if (_appointments[date] == null) {
      _appointments[date] = [];
    }
    _appointments[date]!.add(title);

    _saveAppointmentsToHive();
    setState(() {});
  }

  void _saveAppointmentsToHive() {
    final Map<String, List<String>> stringKeyMap = {};
    _appointments.forEach((key, value) {
      final keyString =
          "${key.year.toString().padLeft(4, '0')}-${key.month.toString().padLeft(2, '0')}-${key.day.toString().padLeft(2, '0')}";
      stringKeyMap[keyString] = value;
    });
    _appointmentsBox.putAll(stringKeyMap);
  }

  void _confirmDelete(BuildContext context, DateTime date, int index) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Delete Appointment"),
        content: Text("Are you sure you want to delete this appointment?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text("Delete"),
          ),
        ],
      ),
    );

    if (shouldDelete ?? false) {
      setState(() {
        _appointments[date]?.removeAt(index);
        final keyString =
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";

        if (_appointments[date]!.isEmpty) {
          _appointments.remove(date);
          _appointmentsBox.delete(keyString);
        } else {
          _appointmentsBox.put(keyString, _appointments[date]);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final horizontalPadding = size.width * 0.04;
    final verticalPadding = size.height * 0.02;

    return Scaffold(
      backgroundColor: AppColor.color1,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.color6,
        title: Text(
          "Doctor Appointments",
          style: TextStyle(
            fontFamily: "Gilroy-Bold",
            fontSize: size.width * 0.05,
          ),
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: horizontalPadding,
            right: horizontalPadding,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Calendar
              Container(
                margin: EdgeInsets.symmetric(vertical: verticalPadding),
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
                      selectedDayPredicate: (day) =>
                          isSameDay(_selectedDay, day),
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
              // Button
              Center(
                child: ElevatedButton(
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
              ),
              SizedBox(height: size.height * 0.01),
              // Appointment List
              ...(_appointments.entries
                      .where((entry) => entry.value.isNotEmpty)
                      .toList()
                    ..sort((a, b) => a.key.compareTo(b.key)))
                  .map<Widget>((entry) {
                final date = entry.key;
                final formattedDate = "${date.day}/${date.month}/${date.year}";

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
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
                    ...entry.value.asMap().entries.map(
                      (entryMap) {
                        final index = entryMap.key;
                        final title = entryMap.value;

                        return ListTile(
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
                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: Colors.grey),
                            onPressed: () {
                              _confirmDelete(context, date, index);
                            },
                          ),
                        );
                      },
                    ),
                  ],
                );
              }).toList(),
              SizedBox(height: 24),
            ],
          ),
        ),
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
      content: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.3,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                decoration:
                    InputDecoration(labelText: "Doctor appointment note"),
              ),
            ],
          ),
        ),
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
