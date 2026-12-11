import 'package:bmi_app/Screens/home_page.dart';
import 'package:bmi_app/core/const/const_App.dart';
import 'package:flutter/material.dart';

class CalculateBMI extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final user = ModalRoute.of(context)!.settings.arguments as DataUser;

    return Scaffold(
      backgroundColor: CollorApp().backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Header =====
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 25),
                color: const Color(0xff24263B),
                child: Text(
                  "BMI Calculator",
                  textAlign: TextAlign.center,
                  style: StyleText().titleStyle,
                ),
              ),

              // ===== Title =====
              Padding(
                padding: const EdgeInsets.fromLTRB(25, 30, 25, 20),
                child: Text(
                  "Your Result",
                  style: TextStyle(
                    color: CollorApp().titleColor,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // ===== Result Card =====
              Expanded(
                child: Container(
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: CollorApp().unsSlectColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 70),
                      Text(
                        user.getBmiStatus,
                        style: TextStyle(
                          color: user.getBmiColor,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        user.calculateBmi.toStringAsFixed(1),
                        style: TextStyle(
                          color: CollorApp().titleColor,
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 90),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          user.getBmiDescription,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: CollorApp().hintColor,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 30),
            color: CollorApp().buttomColor,
            child: Text(
              'Re - Calculate',
              textAlign: TextAlign.center,
              style: StyleText().titleButtom,
            ),
          ),
        ),
      ),
    );
  }
}
