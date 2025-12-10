import 'package:flutter/material.dart';
import 'package:machine_test/data/models/item.dart';
import 'package:machine_test/providers/item_provider.dart';
import 'package:machine_test/ui/widgets/custom_text_field.dart';
import 'package:machine_test/ui/widgets/loading_button.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class ItemEditScreen extends StatefulWidget {
  final ItemModel? item;
  const ItemEditScreen({super.key, this.item});

  @override
  State<ItemEditScreen> createState() => _ItemEditScreenState();
}

class _ItemEditScreenState extends State<ItemEditScreen> {
  final _form = GlobalKey<FormState>();
  final titleC = TextEditingController();
  final descC = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      titleC.text = widget.item!.title;
      descC.text = widget.item!.description ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemProv = Provider.of<ItemProvider>(context);
    final isEdit = widget.item != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Item' : 'Add Item')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _form,
              child: Column(
                children: [
                  CustomTextField(controller: titleC, label: 'Title', validator: (v) => (v==null||v.isEmpty)?'Enter title':null),
                  const SizedBox(height: 12),
                  CustomTextField(controller: descC, label: 'Description', maxLines: 4),
                  const SizedBox(height: 20),
                  LoadingButton(
                    loading: false,
                    text: isEdit ? 'Update' : 'Save',
                    onPressed: () async {
                      if (_form.currentState?.validate() ?? false) {
                        final now = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
                        final model = ItemModel(
                          id: widget.item?.id,
                          title: titleC.text.trim(),
                          description: descC.text.trim(),
                          createdAt: widget.item?.createdAt ?? now,
                        );
                        if (isEdit) {
                          await itemProv.updateItem(model);
                        } else {
                          await itemProv.addItem(model);
                        }
                        if (mounted) Navigator.pop(context);
                      }
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
