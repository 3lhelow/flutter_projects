import 'package:flutter/material.dart';
import 'package:toku/utilities/custom_app_bar.dart';
import 'package:toku/utilities/item_object.dart';
import 'package:toku/utilities/list_view_item.dart';

import '../models/item_model.dart';

class FamilyPage extends StatelessWidget {
  final List<ItemModel> items = ItemObject.getItems(ItemType.family);

  FamilyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(color: const Color(0xff46322B), title: 'Family'),
      body: ListViewItem(items: items, color: Color(0xff558837)),
    );
  }
}
