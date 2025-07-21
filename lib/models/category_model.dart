import 'package:flutter/material.dart';

class CategoryModel {
  String id;
  String name;
  IconData icon;
  String imageName;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.imageName,
  });

  static List<CategoryModel> categories = [
    CategoryModel(
      id: "1",
      name: "Sport",
      icon: Icons.sports_basketball,
      imageName: "assets/images/sport_black.png",
    ),
    CategoryModel(
      id: "2",
      name: "Birthday",
      icon: Icons.cake,
      imageName: "assets/images/birthday_black.png",
    ),
    CategoryModel(
      id: "3",
      name: "Exhibition",
      icon: Icons.inventory,
      imageName: "assets/images/exhibition_black.png",
    ),
    CategoryModel(
      id: "4",
      name: "Meeting",
      icon: Icons.more_time,
      imageName: "assets/images/meeting_black.png",
    ),
  ];
}
