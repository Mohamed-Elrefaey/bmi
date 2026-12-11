import 'package:flutter/material.dart';

class CollorApp {
  Color backgroundColor = const Color(0xff1C2135);
  Color hintColor = const Color(0xff8B8C9E);
  Color titleColor = const Color(0xffFFFFFF);
  Color buttomColor = const Color(0xff3D81E8);
  Color selectColor = const Color(0xff24263B);
  Color unsSlectColor = const Color(0xff333244);
}

class StyleText {
  TextStyle titleStyle = TextStyle(
    color: CollorApp().titleColor,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  TextStyle subtitleStyle = TextStyle(
    color: CollorApp().hintColor,
    fontSize: 20,
    fontWeight: FontWeight.w400,
  );
  TextStyle numStyle = TextStyle(
    color: CollorApp().titleColor,
    fontSize: 40,
    fontWeight: FontWeight.bold,
  );
  TextStyle titleButtom = TextStyle(
    color: CollorApp().titleColor,
    fontSize: 32,
    fontWeight: FontWeight.w600,
  );
}
