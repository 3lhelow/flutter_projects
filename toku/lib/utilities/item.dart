import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku/models/item_model.dart';

class Item extends StatelessWidget {
  final ItemModel itemModel;
  final Color color;

  const Item({super.key, required this.itemModel, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color,
      child: Row(
        children: [
          if (itemModel.image != null)
            Container(
              color: Color(0xffFFF6DC),
              child: Image.asset(itemModel.image!),
            ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    itemModel.japanName,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    itemModel.englishName,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              onPressed: () async {
                final player = AudioPlayer();
                await player.setVolume(1);
                await player.play(AssetSource(itemModel.sound));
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
