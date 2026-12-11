import 'package:bmi_app/core/Routes/appRoutes.dart';
import 'package:bmi_app/core/const/const_App.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isswitch = true;
  double numSlider = 150;
  bool isMale = true;
  int weight = 60;
  int age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CollorApp().backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 13),
              color: Color(0xff24263B),
              child: Row(
                children: [
                  SizedBox(width: 25),
                  Switch(
                    activeThumbColor: CollorApp().buttomColor,
                    thumbColor: WidgetStatePropertyAll(CollorApp().buttomColor),
                    value: isswitch,
                    onChanged: (value) {
                      setState(() {
                        isswitch = value;
                      });
                    },
                  ),
                  SizedBox(width: 30),
                  Text(
                    "BMI Calculator",
                    style: StyleText().titleStyle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14.0),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isMale = true;
                          });
                        },
                        child: GendreWidget(
                          image: 'assets/icons/male-icon.png',
                          title: 'Male',
                          color: isMale
                              ? CollorApp().selectColor
                              : CollorApp().unsSlectColor,
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isMale = false;
                          });
                        },
                        child: GendreWidget(
                          image: 'assets/icons/female-icon.png',
                          title: 'Female',
                          color: isMale
                              ? CollorApp().unsSlectColor
                              : CollorApp().selectColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xff24263B),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 25),
                      Text("Height", style: StyleText().subtitleStyle),
                      SizedBox(height: 6),

                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: numSlider.round().toString(),
                              style: StyleText().numStyle,
                            ),
                            TextSpan(
                              text: "cm",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: .w500,
                                color: Color(0xffFFFFFF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Slider(
                          value: numSlider,
                          min: 50,
                          max: 200,
                          activeColor: CollorApp().buttomColor,
                          onChanged: (value) {
                            setState(() {
                              numSlider = value;
                            });
                          },
                        ),
                      ),
                      SizedBox(height: 35),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Row(
                children: [
                  ItemWidget(
                    title: 'Weight',
                    num: weight,
                    onAdd: () => setState(() {
                      weight++;
                    }),
                    onRemove: () => setState(() {
                      if (weight > 1) {
                        weight--;
                      }
                      ;
                    }),
                  ),
                  ItemWidget(
                    title: 'Age',
                    num: age,
                    onAdd: () => setState(() {
                      age++;
                    }),
                    onRemove: () => setState(() {
                      if (age > 1) {
                        age--;
                      }
                    }),
                  ),
                ],
              ),
            ),
            SizedBox(height: 27),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: GestureDetector(
          onTap: () => Navigator.of(context).pushNamed(
            Approutes().calcBmi,
            arguments: DataUser(
              gendre: isMale,
              height: numSlider,
              weight: weight,
              age: age,
            ),
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 30),
            color: CollorApp().buttomColor,
            child: Text(
              'Calculate',
              textAlign: TextAlign.center,
              style: StyleText().titleButtom,
            ),
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class GendreWidget extends StatelessWidget {
  new({
    super.key,
    required this.image,
    required this.title,
    required this.color,
  });

  String image;
  String title;
  Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color,
      ),
      child: Column(
        children: [
          SizedBox(height: 25),
          Image.asset(image),
          SizedBox(height: 19),

          Text(title, style: StyleText().subtitleStyle),
          SizedBox(height: 17),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class ItemWidget extends StatelessWidget {
  new({
    super.key,
    required this.title,
    required this.num,
    required this.onAdd,
    required this.onRemove,
  });
  final String title;
  final int num;
  void Function() onAdd;
  void Function() onRemove;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Color(0xff24263B),
        ),
        child: Column(
          children: [
            SizedBox(height: 15),
            Text(title, style: StyleText().subtitleStyle),
            SizedBox(height: 5),

            Text(num.toString(), style: StyleText().numStyle),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: .spaceAround,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xff8B8C9E),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: IconButton(
                    color: Color(0xffFFFFFF),
                    onPressed: onAdd,
                    icon: Icon(Icons.add),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xff8B8C9E),
                    borderRadius: BorderRadius.circular(50),
                    boxShadow: [],
                  ),
                  child: IconButton(
                    color: Color(0xffFFFFFF),
                    onPressed: onRemove,
                    icon: Icon(Icons.remove),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}

class DataUser {
  bool gendre;
  double height;
  int weight;
  int age;
  DataUser({
    required this.gendre,
    required this.height,
    required this.weight,
    required this.age,
  });

  double get calculateBmi {
    final double heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  /// بترجع الحالة حسب تصنيف منظمة الصحة العالمية (WHO).
  String get getBmiStatus {
    final double bmi = calculateBmi;
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    if (bmi < 35) return 'Obese Class I';
    if (bmi < 40) return 'Obese Class II';
    return 'Obese Class III';
  }

  /// كل رينج ليه لون مختلف.
  Color get getBmiColor {
    final double bmi = calculateBmi;
    if (bmi < 18.5) return const Color(0xff4FC3F7); // أزرق فاتح - نحافة
    if (bmi < 25) return const Color(0xff21BF73); // أخضر - طبيعي
    if (bmi < 30) return const Color(0xffFFC107); // أصفر - وزن زيادة
    if (bmi < 35) return const Color(0xffFF9800); // برتقالي - سمنة درجة أولى
    if (bmi < 40)
      return const Color(0xffF4511E); // برتقالي غامق - سمنة درجة تانية
    return const Color(0xffD32F2F); // أحمر - سمنة مفرطة
  }

  /// بترجع جملة شرح/نصيحة حسب الحالة.
  String get getBmiDescription {
    final double bmi = calculateBmi;
    if (bmi < 18.5) {
      return 'You have a lower than normal body weight. You can eat a bit more.';
    }
    if (bmi < 25) {
      return 'You have a normal body weight. Good job!';
    }
    if (bmi < 30) {
      return 'You have a higher than normal body weight. Try to exercise more.';
    }
    if (bmi < 35) {
      return 'You are in Obese Class I. Consider a balanced diet and regular exercise.';
    }
    if (bmi < 40) {
      return 'You are in Obese Class II. It is recommended to consult a doctor.';
    }
    return 'You are in Obese Class III. Please consult a doctor as soon as possible.';
  }
}
