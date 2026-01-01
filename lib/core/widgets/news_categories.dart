import 'package:flutter/material.dart';

class NewsCategories extends StatelessWidget {
  final String news;
  final bool isSelected;

  const NewsCategories({super.key, required this.news, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? Color(0xffFF5E00) : Colors.white,
        borderRadius: const BorderRadius.all(Radius.circular(25)),

      ),
      child: Center(
        child: Text(
          news,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}