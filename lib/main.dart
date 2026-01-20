import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:learnexa/AdminComputerLessonPage.dart';
import 'package:learnexa/AdminHomePage.dart';
import 'package:learnexa/AdminLogin.dart';
import 'package:learnexa/UserRateus.dart';
import 'Register.dart';
import 'SplashScreen.dart';
import 'UserCivilCourse.dart';
import 'UserHomePage.dart';
import 'UserLogin.dart';
import 'firebase_options.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: firstscreen()
    );
  }
}
