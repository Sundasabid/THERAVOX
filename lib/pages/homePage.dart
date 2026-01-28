import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:theravoxprofile/main.dart';
import '\ai.dart';

import 'meetings.dart';

var reminder1="Taking time to rest and practice self-compassion can help you recover and feel more balanced."
;
String? reminder2 = "Taking small breaks throughout the day can help manage stress and improve your mood.";
String reminder3 = "Remember to take deep breaths, focus on the Present"; // Default for the third reminder

var username = "Anber"; // Later change string anber to whatever user writes in login page.
const subTextColor = Color(0xff3b2f4d);
const reminderCardColor = Color(0xfff3e6fb);
var mainFontStyle = GoogleFonts.poppins(
  color: Color(0xff2d1e3f),
  fontSize: 20,
  fontWeight: FontWeight.bold,
); //Google Font Poppin for now.
final PageController _pageController = PageController(viewportFraction: 0.7);


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override

  void initState() {
    // TODO: implement initState
    super.initState();
    /*
    FirebaseFirestore.instance
        .collection('orders')
        .doc('Ali')
        .get()
        .then((DocumentSnapshot doc) {
      reminder1 = doc['Tip'];
      //yes=reminder1;
    });

     */
  }


  //readTwoLatestTipsFromSecondaryFirebase(context);

/*
  Future<void> readTwoLatestTipsFromSecondaryFirebase(BuildContext context) async {
    String? tempReminder1;
    String? tempReminder2;

    try {
      final FirebaseApp secondaryApp = Provider.of<FirebaseApp>(context, listen: false);
      final FirebaseFirestore firestore = FirebaseFirestore.instanceFor(app: secondaryApp);
      final String collectionName = 'orders';

      QuerySnapshot snapshot = await firestore
          .collection(collectionName)
          .orderBy('Date and Time', descending: true)
          .limit(2)
          .get();

      if (snapshot.docs.isNotEmpty) {
        if (snapshot.docs.length >= 1) {
          final doc1Data = snapshot.docs[0].data() as Map<String, dynamic>?;
          tempReminder1 = doc1Data != null && doc1Data.containsKey('Tip') ? doc1Data['Tip']?.toString() : null;
          print('Tip from latest document (reminder1): $tempReminder1');
        }

        if (snapshot.docs.length >= 2) {
          final doc2Data = snapshot.docs[1].data() as Map<String, dynamic>?;
          tempReminder2 = doc2Data != null && doc2Data.containsKey('Tip') ? doc2Data['Tip']?.toString() : null;
          print('Tip from second latest document (reminder2): $tempReminder2');
        }
      } else {
        print('No documents found in collection "$collectionName".');
      }
    } catch (e) {
      print('Error reading data from secondary Firebase: $e');
      // Keep the default loading messages in case of an error
    } finally {
      setState(() {
        reminder1 = tempReminder1 ?? reminder1; // Use fetched value or keep existing
        reminder2 = tempReminder2 ?? reminder2; // Use fetched value or keep existing
      });
    }
  }
*/
  @override
  Widget build(BuildContext context) {
    List<Widget> cardList = [
      _buildReminderCard(title: "Reminder", content: reminder1),
      _buildReminderCard(title: "Reminder", content: reminder2),
      _buildReminderCard(title: "Reminder", content: reminder3),
    ];

    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: Text(
          "Welcome to Theravox",
          style: GoogleFonts.poppins(
            color: reminderCardColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xff2d1e3f),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Color(0xFFebccfb), Color(0xFFd4b5f9), Color(0xFFc59df5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 1,
                  child: Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xffa47dab),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 15,
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Align(
                                    alignment: Alignment.bottomLeft,
                                    child: FittedBox(
                                        child: Text(
                                          "Talk to Theravox",
                                          style: GoogleFonts.poppins(
                                            color: reminderCardColor,
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ))),
                              ),
                              Expanded(
                                  flex: 1,
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "How have you been feeling lately?",
                                      style: GoogleFonts.poppins(
                                        color: subTextColor,
                                        fontSize: 15,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  )),
                              Expanded(
                                flex: 2,
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15, bottom: 15),
                                      child: Expanded(
                                          flex: 2,
                                          child: ElevatedButton(
                                            onPressed: () {
    Navigator.pushReplacement(context,
    MaterialPageRoute(builder: (context) => ai()));
    },
                                            style: ElevatedButton.styleFrom(
                                                backgroundColor: reminderCardColor,
                                                shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(15))),
                                            child: Align(
                                              alignment: Alignment.center,
                                              child: Text(
                                                "Start Chat",
                                                style: GoogleFonts.poppins(color: subTextColor),
                                              ),
                                            ),
                                          )),
                                    ),
                                    Expanded(flex: 3, child: Container())
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                    child: PageView.builder(
                        controller: _pageController,
                        itemCount: cardList.length,
                        itemBuilder: (context, index) {
                          return cardList[index];
                        }))
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderCard({required String title, required String? content}) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
            backgroundColor: reminderCardColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Align(
                  alignment: Alignment.bottomLeft,
                  child: FittedBox(
                      child: Text(
                        title,
                        style: GoogleFonts.poppins(
                          color: subTextColor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ))),
            ),
            Divider(
              color: Color(0xff5a3a1d),
            ),
            Expanded(
                flex: 3,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    content ?? "No reminder available.", // Show a default message if content is null
                    style: GoogleFonts.poppins(color: subTextColor, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                )),
            Expanded(flex: 2, child: Container()),
          ],
        ),
      ),
    );
  }
}
