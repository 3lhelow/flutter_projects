import 'package:basketball_counter_app/app_button.dart';
import 'package:basketball_counter_app/teams.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Basketball counter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PointsCounter(),
    );
  }
}

class PointsCounter extends StatelessWidget {
  const PointsCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text("Points Counter", style: TextStyle(color: Colors.white)),
      ),

      // column, divider, column
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Teams(score: 0, teamName: "Team A"),
                  const SizedBox(
                    height: 450,
                    child: VerticalDivider(color: Colors.grey, thickness: 1),
                  ),
                  Teams(score: 0, teamName: "Team B"),
                ],
              ),
            ),
            const Spacer(flex: 4),
            AppButton(text: "Add 1 Point", onPressed: () {}),
            const Spacer(flex: 4),
          ],
        ),
      ),
    );
  }
}
