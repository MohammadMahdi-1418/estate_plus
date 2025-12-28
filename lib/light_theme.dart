import 'package:flutter/material.dart';

class MyColor {
  MyColor._();
  static const blueColor = Color.fromARGB(255, 56, 78, 104);
  static const darkBlueTextColor = Color.fromARGB(255, 31, 52, 67);
  static const greyColor = Color.fromARGB(255, 72, 93, 118);
  static const redColor = Color.fromARGB(255, 245, 86, 76);
  static const whiteColor = Color.fromARGB(255, 255, 255, 255);
  static const greenColor = Color.fromARGB(255, 91, 192, 190);
  static const white2Color = Color.fromARGB(255, 244, 244, 244);
}

class MyTextStyle {
  MyTextStyle._();
  static const TextStyle header1 = TextStyle(
    color: MyColor.white2Color,
    fontSize: 19,
    fontFamily: 'vazir',
    fontWeight: FontWeight.w700,
  );
  static const TextStyle header2 = TextStyle(
    color: MyColor.darkBlueTextColor,
    fontSize: 18,
    fontFamily: 'vazir',
    fontWeight: FontWeight.w600,
  );

  static const TextStyle text1 = TextStyle(
    color: MyColor.greyColor,
    fontSize: 15,
    fontFamily: 'vazir',
    fontWeight: FontWeight.w500,
  );

  static const TextStyle sub1 = TextStyle(
    color: MyColor.white2Color,
    fontSize: 14,
    fontFamily: 'vazir',
    fontWeight: FontWeight.w500,
  );
}
