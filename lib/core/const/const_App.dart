import 'package:flutter/material.dart';

class CollorApp {
  Color backgroundColorDark = const Color(0xff1C2135);
  Color backgroundItemColorDark = const Color(0xff24263B);

  Color hintColorDark = const Color(0xff8B8C9E);
  Color titleColorDark = const Color(0xffFFFFFF);
  Color buttomColor = const Color(0xff3D81E8);
  Color selectColorDark = const Color(0xff24263B);
  Color unsSlectColorDark = const Color(0xff333244);

  Color backgroundColorLight = const Color(0xffF8F9FA);
  Color backgroundItemColorLight = const Color(0xffFFFFFF);

  Color hintColorLight = const Color(0xff6C757D);
  Color titleColorLight = const Color(0xff2D3436);
  Color selectColorLight = const Color(0xffFFFFFF);
  Color unsSlectColorLight = const Color(0xffE9ECEF);
}

class StyleText {
  TextStyle titleStyle = TextStyle(
    color: CollorApp().titleColorDark,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  TextStyle subtitleStyle = TextStyle(
    color: CollorApp().hintColorDark,
    fontSize: 20,
    fontWeight: FontWeight.w400,
  );
  TextStyle numStyle = TextStyle(
    color: CollorApp().titleColorDark,
    fontSize: 40,
    fontWeight: FontWeight.bold,
  );
  TextStyle titleButtom = TextStyle(
    color: CollorApp().titleColorDark,
    fontSize: 32,
    fontWeight: FontWeight.w600,
  );
}
