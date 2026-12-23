import 'package:flutter/material.dart';
import 'package:toku/widgets/category_item.dart';

class TokuApp extends StatelessWidget {
  const TokuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFEF6DB),
      appBar: AppBar(
        title: const Text("Tokku", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xff46322B),
      ),

      body: Column(
        children: const [
          CategoryItem(title: "Numbers", color: Color(0xffEF9235)),
          CategoryItem(title: "Color", color: Color(0xff79359F)),
          CategoryItem(title: "Family Members", color: Color(0xff558837)),
          CategoryItem(title: "Phrases", color: Color(0xff50ADC7)),
        ],
      ),
    );
  }
}
