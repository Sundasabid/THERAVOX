import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:device_calendar/device_calendar.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:intl/intl.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';


const reminderCardColor = Color(0xfff3e6fb);


class CalendarEventScreen extends StatefulWidget {
  const CalendarEventScreen({Key? key}) : super(key: key);

  @override
  State<CalendarEventScreen> createState() => _CalendarEventScreenState();
}


class _CalendarEventScreenState extends State<CalendarEventScreen> {
  /*
  void readAllOrders() async {
    final FirebaseApp secondaryApp = Provider.of<FirebaseApp>(context, listen: false);

    final FirebaseFirestore firestore = FirebaseFirestore.instanceFor(app: secondaryApp);

    QuerySnapshot snapshot = await firestore.collection('orders').get();

    for (var doc in snapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;

      final dateTime = data['Date And Time'];
      final tip = data['Tip'];

      _eventDetails[dateTime.parse()]!.add({

        "title":  title,
        'start': dateTime.parse(),

      });




    }
  }*/

  List<Widget> _buildUpcomingEventCards() {
    final now = DateTime.now();
    final upcoming = <Map<String, dynamic>>[];


    final eventKey = DateTime(2025, 6, 1, 12, 2);
    final eventkey = DateTime(2025, 5, 31, 12, 2);
    if (_eventDetails[eventKey] == null) {
      _eventDetails[eventKey] = [];
    }

    _eventDetails[eventKey]!.add({
      "title": title,
      'start': eventKey,
    });
    if (_eventDetails[eventkey] == null) {
      _eventDetails[eventkey] = [];
    }

    _eventDetails[eventkey]!.add({
      "title": title,
      'start': eventkey,
    });





    _eventDetails.forEach((date, events) {
      for (var event in events) {
        if ((event['start'] as DateTime).isAfter(now)) {
          upcoming.add(event);
        }
      }
    });

    upcoming.sort((a, b) =>
        (a['start'] as DateTime).compareTo(b['start'] as DateTime));

    return upcoming.map((event) {
      final DateTime start = event['start'];
      final String formattedDate = DateFormat('EEE, MMM d – h:mm a').format(
          start);
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Card(
          elevation: 3,
          color: reminderCardColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: Icon(Icons.event, color: Colors.deepPurple),
            title: Text(
              event['title'],
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              formattedDate,
              style: GoogleFonts.poppins(color: Colors.grey[700], fontSize: 13),
            ),
          ),
        ),
      );
    }).toList();
  }
/*
 void addExternalEvent({
   required String title,
   required DateTime start,
 }) {
   final DateTime dateKey = DateTime(start.year, start.month, start.day);

   if (_eventDetails[dateKey] == null) {
     _eventDetails[dateKey] = [];
   }

   _eventDetails[dateKey]!.add({
     'title': title,
     'start': start,
     'time': TimeOfDay(hour: start.hour, minute: start.minute),
   });


   setState(() {}); // refresh calendar UI
 }
*/
  Map<DateTime, List<Map<String, dynamic>>> _eventDetails = {};

  final DeviceCalendarPlugin _deviceCalendarPlugin = DeviceCalendarPlugin();
  Calendar? _selectedCalendar;
  var title = "Therapy Session";
  DateTime _selectedDay = DateTime.now();



  @override
  void initState() {
    super.initState();
/*
   addExternalEvent(
     title: 'Follow-up Session',
     start: DateTime(2025, 5, 30, 16, 45), // 30 May 2025, 4:45 PM
   );
   */
    //_buildUpcomingEventCards();
    _initCalendarsAndEvents();
  }

  Future<void> _initCalendarsAndEvents() async {
    /*
   FirebaseFirestore.instance.collection('make_events').snapshots().listen((snapshot) {
     for (var doc in snapshot.docChanges) {
       if (doc.type == DocumentChangeType.added) {
         final data = doc.doc.data()!;
         addExternalEvent(
           title: data['title'],
           start: DateTime.parse(data['start']),
         );
       }
     }
   });

*/

    await _retrieveCalendars();
    // await _createEvent();
  }

  Future<void> _retrieveCalendars() async {
    var permissionsGranted = await _deviceCalendarPlugin.hasPermissions();
    if (permissionsGranted.isSuccess && !permissionsGranted.data!) {
      permissionsGranted = await _deviceCalendarPlugin.requestPermissions();
    }

    if (permissionsGranted.isSuccess && permissionsGranted.data!) {
      final calendarsResult = await _deviceCalendarPlugin.retrieveCalendars();
      setState(() {
        _selectedCalendar = calendarsResult.data!.first;
      });
    }
  }
/*
 Future<void> _createEvent() async {
   if (_selectedCalendar == null) return;
   final tz.TZDateTime startTime = tz.TZDateTime.from(_selectedDay, tz.local);
   final tz.TZDateTime endTime = startTime.add(Duration(hours: 1));

   final event = Event(
     _selectedCalendar!.id,
     title: title,
     start: startTime,
     end: endTime,
   );

   await _deviceCalendarPlugin.createOrUpdateEvent(event);

   final eventDate = DateTime(
       _selectedDay.year, _selectedDay.month, _selectedDay.day);
   setState(() {
     if (_eventDetails[eventDate] == null) {
       _eventDetails[eventDate] = [];
     }

     _eventDetails[eventDate]!.add({
       'title': title,
       'start': startTime,
     });


   });
 }

*/


  @override
  Widget build(BuildContext context) {
    return Scaffold(


        appBar: AppBar(
          backgroundColor: Color(0xff2d1e3f),
          title: Text(
            'Your Meetings',
            style: GoogleFonts.poppins(
              color: reminderCardColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: Container(
          decoration: BoxDecoration(

            gradient: LinearGradient(colors: [
              Color(0xFFebccfb),
              Color(0xFFd4b5f9),
              Color(0xFFc59df5),
            ],
                begin: Alignment.topLeft, end: Alignment.bottomRight
            ),

          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),


            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    width: MediaQuery
                        .of(context)
                        .size
                        .width * 0.7, // shrink from full width

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: reminderCardColor,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: TableCalendar(
                        focusedDay: DateTime.now(),
                        firstDay: DateTime.utc(2020, 1, 1),
                        lastDay: DateTime.utc(2030, 12, 31),
                        selectedDayPredicate: (day) =>
                            isSameDay(day, _selectedDay),
                        rowHeight: 40,


                        eventLoader: (day) {
                          final dateKey = DateTime(day.year, day.month, day.day);
                          return _eventDetails[dateKey]?.map((
                              e) => e['title'] as String).toList() ?? [];
                        },
                        daysOfWeekStyle: DaysOfWeekStyle(
                          weekdayStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: Color(0xff2d1e3f),
                          ),
                          weekendStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: Colors.deepPurple,
                          ),
                        ),
                        headerStyle: HeaderStyle(
                          formatButtonVisible: false,
                          titleTextStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Color(0xff2d1e3f),
                          ),
                          leftChevronIcon: Icon(Icons.chevron_left, color: Color(
                              0xff2d1e3f)),
                          rightChevronIcon: Icon(
                              Icons.chevron_right, color: Color(0xff2d1e3f)),
                        ),

                        calendarBuilders: CalendarBuilders(
                          markerBuilder: (context, date, events) {
                            if (events.isNotEmpty) {
                              return Positioned(
                                top: 11, // Try adjusting this value
                                child: Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.red,
                                  ),
                                ),
                              );
                            }
                            return SizedBox.shrink();
                          },
                        ),
                        calendarStyle: CalendarStyle(
                          //tablePadding: EdgeInsets.symmetric(horizontal: 1),
                          defaultTextStyle: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: Color(0xff2d1e3f)
                          ),
                          outsideDaysVisible: false,
                          weekendTextStyle: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: Color(0xff2d1e3f)
                          ),
                          todayTextStyle: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: reminderCardColor
                          ),
                          selectedTextStyle: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: reminderCardColor,
                          ),

                          todayDecoration: BoxDecoration(
                            color: Color(0xffb983ff),

                            //color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          selectedDecoration: BoxDecoration(
                            color: Color(0xff9b72ff),
                            //color: Colors.black,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                Expanded(
                  flex:2,
                  child: ListView(
                    children: _buildUpcomingEventCards(),
                  ),
                ),

              ],
            ),

          ),
        ),
        );
    }
}
