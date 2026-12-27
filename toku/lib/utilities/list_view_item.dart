import 'package:flutter/material.dart';

import '../models/item_model.dart';
import 'item.dart';

class ListViewItem extends StatelessWidget {
  final List<ItemModel> items;
  final Color color;

  const ListViewItem({super.key, required this.items, required this.color});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Item(itemModel: items[index], color: color);
      },
      separatorBuilder: (BuildContext context, int index) {
        return Divider(
          height: 1,
          thickness: 1,
          color: Colors.grey,
          indent: items[index].image != null ? 100 : 0,
        );
      },
    );
  }
}
