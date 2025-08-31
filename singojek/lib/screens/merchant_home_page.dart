import 'package:flutter/material.dart';
import '../models.dart';

class MerchantHomePage extends StatelessWidget {
  const MerchantHomePage({super.key});

  final List<Order> _dummyOrders = const [
    Order(id: '#A123', customerName: 'Budi Santoso', total: 'Rp 63.000', status: 'Diantar'),
    Order(id: '#A124', customerName: 'Cici Paramida', total: 'Rp 40.000', status: 'Diantar'),
    Order(id: '#A125', customerName: 'Asep Sunandar', total: 'Rp 22.000', status: 'Selesai'),
    Order(id: '#A126', customerName: 'Dewi Lestari', total: 'Rp 88.000', status: 'Selesai'),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Merchant'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text('Warung Sate Barokah', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text('Jl. Merdeka No. 17, Jakarta', style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 20),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pendapatan Hari Ini', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 8),
                  const Text('Rp 213.000', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.green)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Pesanan Hari Ini', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ..._dummyOrders.map((order) => _buildOrderCard(order)).toList(),
        ],
      ),
    );
  }

  Widget _buildOrderCard(Order order) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(order.customerName, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('ID Pesanan: ${order.id}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(order.total, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
              order.status,
              style: TextStyle(
                color: order.status == 'Diantar' ? Colors.orange : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}