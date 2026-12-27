import 'package:flutter/material.dart';
import 'package:toku/colors/color_page.dart';
import 'package:toku/home/widgets/category_item.dart';
import 'package:toku/number/number_page.dart';
import 'package:toku/phrases/phrases_page.dart';
import 'package:toku/utilities/app_navigators.dart';

import '../family/family_page.dart';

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
        children: [
          CategoryItem(
            title: "Numbers",
            color: Color(0xffEF9235),
            onTap: () => navigateTo(context, NumberPage()),
          ),
          CategoryItem(
            title: "Color",
            color: Color(0xff79359F),
            onTap: () => navigateTo(context, ColorPage()),
          ),
          CategoryItem(
            title: "Family Members",
            color: Color(0xff558837),
            onTap: () => navigateTo(context, FamilyPage()),
          ),
          CategoryItem(
            title: "Phrases",
            color: Color(0xff50ADC7),
            onTap: () => navigateTo(context, PhrasesPage()),
          ),
        ],
      ),
    );
  }
}
