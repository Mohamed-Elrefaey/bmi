import 'package:bmi_app/Screens/home_page.dart';
import 'package:bmi_app/core/const/const_App.dart';
import 'package:flutter/material.dart';

class CalculateBMI extends StatelessWidget {
  const CalculateBMI({super.key});

  @override
  Widget build(BuildContext context) {
    final user = ModalRoute.of(context)!.settings.arguments as DataUser;

    return Scaffold(
      backgroundColor: CollorApp().backgroundColorDark,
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
                color: CollorApp().selectColorDark,
                child: Text(
                  "BMI Calculator",
                  textAlign: TextAlign.center,
                  style: StyleText().titleStyle,
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: Text(
                  "User Data",
                  style: StyleText().titleStyle.copyWith(fontSize: 24),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow("Gender", user.gendre == true ? 'Male' : 'Female'),
                    _infoRow("Height", user.height.toStringAsFixed(0)),
                    _infoRow("Weight", "${user.weight}"),
                    _infoRow("Age", "${user.age}"),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Expanded(
                child: Container(
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: CollorApp().unsSlectColorDark,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      const Spacer(flex: 2),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text("Your Result", style: StyleText().numStyle),
                      ),
                      const Spacer(flex: 2),
                      Text(
                        user.getBmiStatus,
                        style: StyleText().titleStyle.copyWith(
                          color: user.getBmiColor,
                          fontSize: 24,
                        ),
                      ),
                      const Spacer(flex: 1),
                      Text(
                        user.calculateBmi.toStringAsFixed(1),
                        style: StyleText().numStyle.copyWith(fontSize: 64),
                      ),
                      const Spacer(flex: 2),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          user.getBmiDescription,
                          textAlign: TextAlign.center,
                          style: StyleText().subtitleStyle.copyWith(
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const Spacer(flex: 1),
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

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text("$label:", style: StyleText().subtitleStyle),
          ),
          Text(value, style: StyleText().titleStyle),
        ],
      ),
    );
  }
}
