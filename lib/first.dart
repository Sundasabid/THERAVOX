import 'package:flutter/material.dart';
//import 'package:google_fonts/google_fonts.dart';
//import 'package:timezone/data/latest.dart' as tzdata;
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'screens/profile.dart';
import 'pages/meetings.dart';
import 'pages/homePage.dart';
//import 'pages/try2.dart';
var icon1color= Color(0xFF3E1E68);
var icon2color= Color(0xFF3E1E68);
var icon3color= Color(0xFF3E1E68);


const reminderCardColor=Color(0xfff3e6fb);
const subTextColor=Color(0xff3b2f4d);

class tHeravox extends StatefulWidget {
  tHeravox({super.key});

  @override
  State<tHeravox> createState() => _tHeravoxState();
}

class _tHeravoxState extends State<tHeravox> {
  int _selectedIndex=0;

  final items=<Widget>[
    Icon(Icons.home, color: Color(0xFF3E1E68),),
    Icon(Icons.meeting_room, color: Color(0xFF3E1E68),),
    Icon(Icons.person, color: Color(0xFF3E1E68),)
  ];

  final List<Widget> _screens = [
    Home(),
    CalendarEventScreen(),
    ProfileScreen(),
    // SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
            body: IndexedStack(
              index: _selectedIndex,
              children: _screens,
            ),

            bottomNavigationBar: CurvedNavigationBar(
              color: Color(0xfff3e6fb),

              onTap: (index) {
                setState(() {
                  _selectedIndex = index;


                });
              },
              buttonBackgroundColor: reminderCardColor,


              items: items,
              backgroundColor: Color(0xffc59df5),
              // backgroundColor: Colors.transparent,
            )




        ) );
  }
}




