import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku/models/item_model.dart';

class Item extends StatelessWidget {
  final ItemModel number;
  final Color color;

  const Item({super.key, required this.number, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color, // Color(0xffEF9235)
      child: Row(
        children: [
          if (number.image != null)
            Container(color: Color(0xffFFF6DC), child: Image.asset(number.image!)),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  number.japanName,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  number.englishName,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
          Spacer(flex: 1),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              onPressed: () async {
                final player = AudioPlayer();
                await player.setVolume(1);
                await player.play(AssetSource(number.sound));
              },
              icon: Icon(Icons.play_arrow),
              color: Colors.white,
              iconSize: 30,
            ),
          ),
        ],
      ),
    );
  }
}
