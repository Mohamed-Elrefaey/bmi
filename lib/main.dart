import 'package:bmi_app/Screens/bmi-caculate_page.dart';
import 'package:bmi_app/core/Routes/appRoutes.dart';
import 'package:bmi_app/Screens/home_page.dart';
import 'package:bmi_app/core/const/const_App.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BMIApp());
}

class BMIApp extends StatelessWidget {
  const BMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: Approutes().homePage,
      routes: {
        Approutes().homePage: (context) => const HomePage(),
        Approutes().calcBmi: (context) => const CalculateBMI(),
      },
    );
  }
}
