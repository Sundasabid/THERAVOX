import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/login.dart';

class ProfileScreen extends StatelessWidget {
  void shareApp() {
    Share.share(
      'Discover TheraVox – your voice-based AI therapy companion.\n'
          'Talk freely. Be heard. Start your healing journey today.\n\n',
      subject: 'Check out TheraVox – AI Therapy App',
    );
  }


  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var myfonts = GoogleFonts.poppins;
    var buttonbackground = const Color(0xFF3E1E68); // light lavender
    var icontext = const Color(0xffD1D1E9);
    var iconsign = const Color(0xffFFFFFF);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3E1E68), Color(0xFF9D50BB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),
            Center(
              child: Text(
                "Account",
                style: myfonts(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(
                        Icons.account_box_rounded,
                        size: 65,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "Sundas Abid",
                          style: myfonts(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "sundasabid2614@gmail.com",
                          style: myfonts(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ),


                      Text(
                        "Paid User", // Placeholder - replace with dynamic data
                        style: myfonts(
                          fontSize: 15,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(color: Colors.white, indent: 20.0, endIndent: 20.0),
            Expanded(
              flex:3,
              child:
            ListView(
              children: [
                Material(
                  color: Colors.transparent,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsetsDirectional.symmetric(horizontal: 15.0),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  backgroundColor: buttonbackground,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                  title: Text(
                                    "Subscription Info",
                                    style: myfonts(fontSize: 18, fontWeight: FontWeight.bold, color: iconsign),
                                  ),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "You are currently on the Free Plan.",
                                        style: myfonts(fontSize: 14, color: icontext),
                                        textAlign: TextAlign.center,
                                      ),
                                      const SizedBox(height: 20),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                          print("Upgrade to Premium clicked");
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: buttonbackground,
                                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                        child: Text(
                                          "Upgrade to Premium",
                                          style: myfonts(fontSize: 14, fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: buttonbackground,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  child: Icon(Icons.workspace_premium, color: iconsign, size: 20),
                                ),
                                const Padding(padding: EdgeInsets.all(7.0)),
                                Text("Subscriptions", style: myfonts(fontSize: 15, color: icontext)),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            print("Apply Dark Mode");

                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: buttonbackground,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  child: Icon(Icons.dark_mode, size: 20, color: iconsign),
                                ),
                                const Padding(padding: EdgeInsets.all(7.0)),
                                Text("Dark Mode", style: myfonts(fontSize: 15, color: icontext)),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  backgroundColor: buttonbackground,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                  title: Text(
                                    "Need Help?",
                                    style: myfonts(fontSize: 18, fontWeight: FontWeight.bold, color: iconsign),
                                  ),
                                  content: SingleChildScrollView(
                                    child: Text(
                                      "Got a question, concern, or something on your mind? We’re here to listen — just like TheraVox does.\n\n"
                                          "If you’re facing any issue or need assistance using the app — whether it’s technical help, feedback, or a suggestion — "
                                          "feel free to reach out at sundasabid2614@gmail.com\n\n"
                                          "Our support team will get back to you as soon as possible. Every voice matters here.",
                                      style: myfonts(fontSize: 14, color: icontext),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: buttonbackground,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  child: Icon(Icons.help_outline, size: 20, color: iconsign),
                                ),
                                const Padding(padding: EdgeInsets.all(7.0)),
                                Text("Help", style: myfonts(fontSize: 15, color: icontext)),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            shareApp();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: buttonbackground,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  child: Icon(Icons.share, size: 20, color: iconsign),
                                ),
                                const Padding(padding: EdgeInsets.all(7.0)),
                                Text("Share App", style: myfonts(fontSize: 15, color: icontext)),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  backgroundColor: buttonbackground,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                  title: Text(
                                    "ABOUT US",
                                    style: myfonts(fontSize: 18, fontWeight: FontWeight.bold, color: iconsign),
                                  ),
                                  content: SingleChildScrollView(
                                    child: Text(
                                      "Welcome to TheraVox – a modern solution designed to provide emotional"
                                          "support and mental wellnessthrough intelligent, voice-based conversations.\n"
                                          "Our mission is to make mental health care more accessible, empathetic, and"
                                          "available anytime, anywhere – especially for those who feel unheard. We believe"
                                          "in use of AI for good.\n"
                                          "At TheraVox, we value emotional intelligence, user privacy, and human-centered design.\n"
                                          "We’re building a platform where people can express their feelings and receive thoughtful,"
                                          "calming responses in real-time.\nThanks for being part of our journey toward healing through technology.\n",
                                      style: myfonts(fontSize: 14, color: icontext),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: buttonbackground,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  child: Icon(Icons.info_outline, size: 20, color: iconsign),
                                ),
                                const Padding(padding: EdgeInsets.all(7.0)),
                                Text("About Us", style: myfonts(fontSize: 15, color: icontext)),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () async {

                            try {
                              await FirebaseAuth.instance.signOut();
                              // Navigate user to login or welcome screen
                              Navigator.pushReplacementNamed(context, '/login'); // Change route as needed
                            } catch (e) {
                              print('Logout failed: $e');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Logout failed. Please try again.')),
                              );
                            }

                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: buttonbackground,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  child: Icon(Icons.logout, size: 20, color: iconsign),
                                ),
                                const Padding(padding: EdgeInsets.all(7.0)),
                                Text("Log Out", style: myfonts(fontSize: 15, color: icontext)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),),
          ],
        ),
      ),
    );
  }
}