import 'package:flutter/material.dart';
import 'package:toku/utilities/item.dart';
import 'package:toku/utilities/item_object.dart';

import '../models/item_model.dart';

class NumberPage extends StatelessWidget {
  final List<ItemModel> items = ItemObject.getItems(ItemType.numbers);

  NumberPage({super.key});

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

      body: ListView.separated(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Item(number: items[index], color: Color(0xffEF9235));
        },
        separatorBuilder: (BuildContext context, int index) {
          return const Divider(
            height: 1,
            thickness: 1,
            color: Colors.grey,
            indent: 100,
          );
        },
      ),
    );
  }
}
