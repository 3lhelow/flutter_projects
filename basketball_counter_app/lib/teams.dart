import 'package:flutter/material.dart';

import 'app_button.dart';

class Team extends StatefulWidget {
  final String teamName;

  const Team({super.key, required this.teamName});

  @override
  State<Team> createState() => TeamState();
}

class TeamState extends State<Team> {
  int _score = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(widget.teamName, style: TextStyle(fontSize: 32)),
        Text(_score.toString(), style: TextStyle(fontSize: 150)),

        AppButton(text: 'Add 1 Point', onPressed: () => _addPoints(1)),
        const SizedBox(height: 20),
        AppButton(text: 'Add 2 Point', onPressed: () => _addPoints(2)),
        const SizedBox(height: 20),
        AppButton(text: 'Add 3 Point', onPressed: () => _addPoints(3)),
      ],
    );
  }

  void _addPoints(int point) {
    if (_score + point < 100) {
      setState(() {
        _score += point;
      });
    }
  }

  void reset() {
    setState(() {
      _score = 0;
    });
  }
}
