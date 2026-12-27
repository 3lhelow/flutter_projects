import 'package:flutter/material.dart';
import 'package:toku/models/item_model.dart';
import 'package:toku/utilities/list_view_item.dart';

import '../utilities/custom_app_bar.dart';
import '../utilities/item_object.dart';

class PhrasesPage extends StatelessWidget {
  final List<ItemModel> items = ItemObject.getItems(ItemType.phrases);

  PhrasesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(color: const Color(0xff46322B), title: 'Phrases'),
      body: ListViewItem(items: items, color: Color(0xff50ADC7)),
    );
  }
}
