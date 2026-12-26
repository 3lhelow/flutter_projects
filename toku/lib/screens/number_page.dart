import 'package:flutter/material.dart';

import '../constants/app_images.dart';

class NumberPage extends StatelessWidget {
  const NumberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back_ios),
          color: Colors.white,
        ),
        title: Text("Number", style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xff46322B),
      ),

      body: Container(
        height: 100,
        color: Color(0xffEF9235),
        child: Row(
          children: [
            Container(
              color: Color(0xffFFF6DC),
              child: Image.asset(NumbersAssets.numberOne),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "ichi",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  Text(
                    "one",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            Spacer(flex: 1),
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Icon(Icons.play_arrow, color: Colors.white, size: 30),
            ),
          ],
        ),
      ),
    );
  }
}
