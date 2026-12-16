import 'package:flutter/material.dart';

class EventCategory {
  String id;
  String nameAr;
  String nameEn;
  String imageDark;
  String imageLight;
  IconData icon;
  EventCategory(
    this.id,
    this.nameAr,
    this.nameEn,
    this.imageDark,
    this.imageLight,
    this.icon,
  );
}

Map<String, EventCategory> eventCategories = {
  'sport': EventCategory(
    'sport',
    'رياضة',
    'Sport',
    'assets/images/Sport_dark.png',
    'assets/images/Sport_light.png',
    Icons.directions_bike_outlined,
  ),
  'birthday': EventCategory(
    'birthday',
    'عيد ميلاد',
    'Birthday',
    'assets/images/Birthday_dark.png',
    'assets/images/Birthday_light.png',
    Icons.cake_outlined,
  ),
  'book_club': EventCategory(
    'book_club',
    'نادي الكتاب',
    'Book Club',
    'assets/images/Book Club_dark.png',
    'assets/images/Book Club_light.png',
    Icons.menu_book_outlined,
  ),
  'exhibition': EventCategory(
    'exhibition',
    'معرض',
    'Exhibition',
    'assets/images/Exhibition_dark.png',
    'assets/images/Exhibition_light.png',
    Icons.museum_outlined,
  ),
  'meeting': EventCategory(
    'meeting',
    'اجتماع',
    'Meeting',
    'assets/images/Meeting_dark.png',
    'assets/images/Meeting_light.png',
    Icons.groups_outlined,
  ),
};
