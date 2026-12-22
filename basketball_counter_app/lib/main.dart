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
      home: PointsCounter(),
    );
  }
}

class PointsCounter extends StatelessWidget {
  final GlobalKey<TeamState> teamAKey = GlobalKey<TeamState>();
  final GlobalKey<TeamState> teamBKey = GlobalKey<TeamState>();

  PointsCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text("Points Counter", style: TextStyle(color: Colors.white)),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Team(key: teamAKey, teamName: "Team A"),
                  const SizedBox(
                    height: 450,
                    child: VerticalDivider(color: Colors.grey, thickness: 1),
                  ),
                  Team(key: teamBKey,teamName: "Team B"),
                ],
              ),
            ),
            const Spacer(flex: 4),
            AppButton(
              text: "Reset",
              onPressed: () {
                teamAKey.currentState?.reset();
                teamBKey.currentState?.reset();
              },
            ),
            const Spacer(flex: 4),
          ],
        ),
      ),
    );
  }
}
