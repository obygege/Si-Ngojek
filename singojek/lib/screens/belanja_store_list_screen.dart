import 'package:flutter/material.dart';
import '../models.dart';
import 'order_ojek_screen.dart';

class BelanjaStoreListScreen extends StatelessWidget {
  final String categoryName;
  const BelanjaStoreListScreen({super.key, required this.categoryName});

  final List<Store> stores = const [
      Store(name: 'Toko Kelontong Sejahtera', address: 'Jl. Raya Bogor KM 20', distance: '500 m'),
      Store(name: 'Super Indo', address: 'Jl. Margonda Raya', distance: '1.2 km'),
      Store(name: 'Alfamart', address: 'Jl. Juanda No. 45', distance: '300 m'),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pilih Toko $categoryName')),
      body: ListView.builder(
         padding: const EdgeInsets.all(8),
        itemCount: stores.length,
        itemBuilder: (context, index) {
          final store = stores[index];
          return Card(
            child: ListTile(
              title: Text(store.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(store.address),
              trailing: Text(store.distance, style: const TextStyle(color: Colors.green)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => OrderOjekScreen(orderDetail: 'Belanja di ${store.name}')));
              },
            ),
          );
        },
      ),
    );
  }
}