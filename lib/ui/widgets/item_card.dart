import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:machine_test/data/models/item.dart';

class ItemCard extends StatelessWidget{
  final ItemModel item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  ItemCard({super.key,required this .item,
   required this.onEdit,
   required this.onDelete
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(item.title),
        subtitle: Text(item.description ?? ''),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
          IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
          IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
        ],),
      ),
    );
  }
}
