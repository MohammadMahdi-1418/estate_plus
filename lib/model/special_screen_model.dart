import 'package:estate_plus/light_theme.dart';
import 'package:flutter/material.dart';

class SpecialScreenModel {
  String title;
  IconData iconData;
  int numbers;
  Color backColor;
  SpecialScreenModel({
    required this.backColor,
    required this.iconData,
    required this.title,
    this.numbers = 0,
  });
}

List<SpecialScreenModel> listSpecialScreenModel = [
  SpecialScreenModel(
    backColor: MyColor.greenColor,
    iconData: Icons.description,
    title: 'فایلینگ',
  ),

  SpecialScreenModel(
    backColor: MyColor.greenColor,
    iconData: Icons.assignment,
    title: 'فایلینگ\nبروز رسانی',
  ),
  SpecialScreenModel(
    backColor: MyColor.greenColor,
    iconData: Icons.admin_panel_settings_outlined,
    title: 'فایلینگ\nvip',
  ),

  SpecialScreenModel(
    backColor: MyColor.blueColor,
    iconData: Icons.whatshot,
    title: 'فایل داغ',
    numbers: 3,
  ),
];
