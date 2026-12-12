import 'package:bmi_app/core/Routes/appRoutes.dart';
import 'package:bmi_app/core/const/const_App.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool lightMode = true;
  double height = 150;
  bool isMale = true;
  int weight = 60;
  int age = 20;

  Color _genderBoxColor(bool selected) {
    if (lightMode) {
      return selected
          ? CollorApp().selectColorDark
          : CollorApp().unsSlectColorDark;
    }
    return selected
        ? CollorApp().selectColorLight
        : CollorApp().unsSlectColorLight;
  }

  Color _genderIconColor(bool selected) {
    if (lightMode) {
      return selected ? CollorApp().titleColorDark : CollorApp().hintColorDark;
    }
    return selected ? CollorApp().titleColorLight : CollorApp().hintColorLight;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightMode
          ? CollorApp().backgroundColorDark
          : CollorApp().backgroundColorLight,

      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
                color: lightMode
                    ? CollorApp().backgroundItemColorDark
                    : CollorApp().backgroundItemColorLight,
              ),
              padding: EdgeInsets.symmetric(vertical: 13),

              child: Row(
                children: [
                  SizedBox(width: 25),
                  Switch(
                    activeThumbColor: CollorApp().buttomColor,
                    thumbColor: WidgetStatePropertyAll(CollorApp().buttomColor),
                    value: lightMode,
                    onChanged: (value) {
                      setState(() {
                        lightMode = value;
                      });
                    },
                  ),
                  SizedBox(width: 30),
                  Text(
                    "BMI Calculator",
                    style: TextStyle(
                      color: lightMode
                          ? CollorApp().titleColorDark
                          : CollorApp().titleColorLight,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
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
                          color: _genderBoxColor(isMale),
                          colorImage: _genderIconColor(isMale),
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
                          color: _genderBoxColor(!isMale),
                          colorImage: _genderIconColor(!isMale),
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
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(20),
                    color: lightMode
                        ? CollorApp().backgroundItemColorDark
                        : CollorApp().backgroundItemColorLight,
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
                              text: height.round().toString(),
                              style: TextStyle(
                                color: lightMode
                                    ? CollorApp().titleColorDark
                                    : CollorApp().titleColorLight,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: "cm",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: .w500,
                                color: lightMode
                                    ? CollorApp().hintColorDark
                                    : CollorApp().hintColorLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Slider(
                          value: height,
                          min: 50,
                          max: 200,
                          activeColor: CollorApp().buttomColor,
                          onChanged: (value) {
                            setState(() {
                              height = value;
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
                    colorBox: lightMode
                        ? CollorApp().backgroundItemColorDark
                        : CollorApp().backgroundItemColorLight,
                    colorNum: lightMode
                        ? CollorApp().titleColorDark
                        : CollorApp().titleColorLight,
                  ),
                  ItemWidget(
                    colorBox: lightMode
                        ? CollorApp().backgroundItemColorDark
                        : CollorApp().backgroundItemColorLight,
                    colorNum: lightMode
                        ? CollorApp().titleColorDark
                        : CollorApp().titleColorLight,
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
              height: height,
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
    required this.colorImage,
  });

  String image;
  String title;
  Color color;
  Color colorImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
        borderRadius: BorderRadius.circular(20),
        color: color,
      ),
      child: Column(
        children: [
          SizedBox(height: 25),
          Image.asset(image, color: colorImage),
          SizedBox(height: 19),

          Text(
            title,
            style: StyleText().subtitleStyle.copyWith(color: colorImage),
          ),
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
    required this.colorBox,
    required this.colorNum,
    required this.onAdd,
    required this.onRemove,
  });
  final String title;
  final int num;
  Color colorBox;
  Color colorNum;
  void Function() onAdd;
  void Function() onRemove;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(5),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
          borderRadius: BorderRadius.circular(20),
          color: colorBox,
        ),
        child: Column(
          children: [
            SizedBox(height: 15),
            Text(
              title,
              style: TextStyle(
                color: CollorApp().hintColorDark,
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 5),

            Text(
              num.toString(),
              style: TextStyle(
                color: colorNum,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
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
    if (bmi < 40) {
      return const Color(0xffF4511E); // برتقالي غامق - سمنة درجة تانية
    }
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
