import 'package:flutter/material.dart';

import 'app_button.dart';

class Teams extends StatelessWidget {
  final int score;
  final String teamName;
  
  const Teams({super.key, required this.score, required this.teamName});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(teamName, style: TextStyle(fontSize: 32)),
        Text(score.toString(), style: TextStyle(fontSize: 150)),

        AppButton(text: 'Add 1 Point', onPressed: () {}),
        const SizedBox(height: 20,),
        AppButton(text: 'Add 2 Point', onPressed: () {}),
        const SizedBox(height: 20,),
        AppButton(text: 'Add 3 Point', onPressed: () {}),
      ],
    );
  }
}
