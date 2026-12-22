import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learn Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  static const Color darkSlateBlue = Color(0xFF2B475E);
  static const Color blueGray = Color(0xFF6C8090);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkSlateBlue,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const CircleAvatar(
              radius: 112,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 110,
                backgroundImage: AssetImage("images/tharwat.png"),
              ),
            ),

            Text(
              "Mohamed Elhelow",
              style: GoogleFonts.pacifico(color: Colors.white, fontSize: 32),
            ),

            const Text(
              "Flutter Developer",
              style: TextStyle(
                color: blueGray,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Divider(
              color: blueGray,
              thickness: 2,
              indent: 60,
              endIndent: 60,
              height: 20,
            ),

            const Data(
              iconColor: darkSlateBlue,
              text: '(+20) 1234567890',
              icon: Icons.phone,
            ),

            const Data(
              iconColor: darkSlateBlue,
              text: 'email@example.com',
              icon: Icons.mail,
            ),

          ],
        ),
      ),
    );
  }
}

class Data extends StatelessWidget {
  final Color iconColor;
  final String text;
  final IconData icon;

  const Data({
    super.key,
    required this.iconColor,
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: iconColor, size: 32),
        title: Text(text, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
