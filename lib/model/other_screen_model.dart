import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';

class OtherScreenModel {
  String title;
  String routeName;
  IconData iconData;

  OtherScreenModel({
    required this.iconData,
    required this.routeName,
    required this.title,
  });
}

List<OtherScreenModel> listOtherScreenModelHomePage = [
  OtherScreenModel(iconData: Icons.group, routeName: '', title: 'مشتری ها'),
  OtherScreenModel(
    iconData: Icons.assignment_outlined,
    routeName: '',
    title: 'آگهی ها',
  ),
  OtherScreenModel(
    iconData: Icons.contact_page_outlined,
    routeName: '',
    title: 'فایل شخصی',
  ),
  OtherScreenModel(
    iconData: Icons.book_outlined,
    routeName: '',
    title: 'فایل همکار',
  ),
  OtherScreenModel(
    iconData: Icons.library_books_outlined,
    routeName: '',
    title: 'قرارداد های رهن و اجاره',
  ),
  OtherScreenModel(
    iconData: Icons.visibility_off_outlined,
    routeName: '',
    title: 'استعلام شماره',
  ),
  OtherScreenModel(
    iconData: Icons.home_work_outlined,
    routeName: '',
    title: 'سازنده ها',
  ),
  OtherScreenModel(
    iconData: Icons.person_outline,
    routeName: '',
    title: 'مشاوران',
  ),
];
