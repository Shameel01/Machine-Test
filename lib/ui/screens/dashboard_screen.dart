import 'package:flutter/material.dart';
import 'package:machine_test/data/models/item.dart';
import 'package:machine_test/providers/auth_provider.dart';
import 'package:machine_test/providers/item_provider.dart';
import 'package:machine_test/ui/screens/item_edit_screen.dart';
import 'package:machine_test/ui/widgets/item_card.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});


  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
   final _fakeItems = <ItemModel>[
    ItemModel(id: 1, title: 'Sample 1', description: 'Desc 1', createdAt: '2025-01-01 10:00:00'),
    ItemModel(id: 2, title: 'Sample 2', description: 'Desc 2', createdAt: '2025-01-02 11:00:00'),
  ];
  void initState() {
  super.initState();
  Future.microtask(() => context.read<ItemProvider>().fetchItems());
}
  @override
  Widget build(BuildContext context) {
    final prov = context.watch<ItemProvider>();
     final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title:  Text('Welcome, ${auth.user?.name ?? ''}'),
      actions: [
    IconButton(
      icon: const Icon(Icons.logout),
      onPressed: () async {
        await auth.logout();
        if (context.mounted) {
          Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
        }
      },
    ),
  ],),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => const ItemEditScreen()),
        ).then((_) => context.read<ItemProvider>().fetchItems()),
        child: const Icon(Icons.add),
      ),
      body:  prov.loading
      ? const Center(child: CircularProgressIndicator())
      : prov.items.isEmpty
        ? const Center(child: Text('No items'))
        : ListView.builder(
          itemCount: prov.items.length,
          itemBuilder: (ctx,i){
         final item = prov.items[i];
        return ItemCard(item: item, 
        onEdit: (){ Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ItemEditScreen(item: item), 
      ),
    );}, 
        onDelete: () => prov.deleteItem(item.id!));
      }),
    );
  }
}