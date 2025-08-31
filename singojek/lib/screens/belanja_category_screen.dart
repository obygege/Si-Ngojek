import 'package:flutter/material.dart';
import '../models.dart';
import 'belanja_store_list_screen.dart';

class BelanjaCategoryScreen extends StatelessWidget {
  const BelanjaCategoryScreen({super.key});

  final List<ShoppingCategory> categories = const [
      ShoppingCategory(name: 'Sembako', icon: Icons.shopping_basket),
      ShoppingCategory(name: 'Alat Rumah Tangga', icon: Icons.chair),
      ShoppingCategory(name: 'Buah & Sayur', icon: Icons.local_florist),
      ShoppingCategory(name: 'Elektronik', icon: Icons.electrical_services),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Kategori Belanja')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Card(
            child: ListTile(
              leading: Icon(category.icon, color: Colors.lightBlue.shade400),
              title: Text(category.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => BelanjaStoreListScreen(categoryName: category.name)));
              },
            ),
          );
        },
      ),
    );
  }
}