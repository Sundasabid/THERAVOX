import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:theravoxprofile/first.dart';
import 'package:theravoxprofile/screens/start.dart';
import 'screens/profile.dart';
import 'screens/login.dart';
import 'screens/signup.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:provider/provider.dart';
//late FirebaseFirestore
//secondaryFirestore;


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  /*
  FirebaseApp secondaryApp = await Firebase.initializeApp(
    name: 'secondary',
    options: const FirebaseOptions(
      apiKey: "AIzaSyD0fXcmYDiZZdWz-UQGFGwA4UQQERVoecE",
      appId: "1:724220237918:android:e799c3cf7f4a73ef187ccf",
      messagingSenderId: "484871423681",
      projectId: "foodpanda-14797",
      storageBucket: "foodpanda-14797.firebasestorage.app", // optional
      // authDomain: "YOUR_SECONDARY_AUTH_DOMAIN", // optional
      // databaseURL: "YOUR_DB_URL", // if using RTDB
    ),
  );
  secondaryFirestore=FirebaseFirestore.instanceFor(app: secondaryApp);


  print(Firebase.app('secondaryApp').name);
  runApp(
    Provider<FirebaseApp>.value(
      value: secondaryApp,
      child: theravox(),
    ),
  );
  */

  runApp( theravox());
}

class theravox extends StatelessWidget {

  const theravox({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

        debugShowCheckedModeBanner: false,
        initialRoute:'/start',
        routes: {
    '/start': (context) => const SplashScreen(),
    '/signup': (context) => const signup(),
    '/login': (context) => const login(),

    '/first': (context) =>  tHeravox(),
    },
        );
    }
}