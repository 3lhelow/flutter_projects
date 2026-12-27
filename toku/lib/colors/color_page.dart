import 'package:flutter/material.dart';
import 'package:toku/models/item_model.dart';
import 'package:toku/utilities/custom_app_bar.dart';

import '../utilities/item_object.dart';
import '../utilities/list_view_item.dart';

class ColorPage extends StatelessWidget {
  final List<ItemModel> items = ItemObject.getItems(ItemType.colors);

  ColorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(color: const Color(0xff46322B), title: 'Colors'),
      body: ListViewItem(items: items, color: Color(0xff79359F)),
    );
  }
}
