import 'package:flutter/material.dart';
import '../models.dart';
import 'order_ojek_screen.dart';

class FoodDetailScreen extends StatelessWidget {
  final FoodItem foodItem;
  const FoodDetailScreen({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(foodItem.name),
        backgroundColor: Colors.white,
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => OrderOjekScreen(orderDetail: foodItem.name)));
          },
          child: const Text('Pesan Sekarang'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(foodItem.imagePath, width: double.infinity, height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(foodItem.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(foodItem.restaurant, style: const TextStyle(fontSize: 18, color: Colors.black54)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.grey, size: 16),
                      const SizedBox(width: 4),
                      Text(foodItem.address, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 4),
                   Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text('${_calculateAverageRating(foodItem.reviews)} (${foodItem.reviews.length} ulasan)', style: const TextStyle(color: Colors.grey)),
                    ],
                  ),

                  const Divider(height: 32),

                  const Text('Deskripsi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(foodItem.description, style: const TextStyle(fontSize: 16, color: Colors.black87)),
                  
                  const Divider(height: 32),

                  const Text('Ulasan Pelanggan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  if (foodItem.reviews.isEmpty)
                    const Text('Belum ada ulasan.')
                  else
                    ...foodItem.reviews.map((review) => _buildReviewCard(review)).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _calculateAverageRating(List<Review> reviews) {
    if (reviews.isEmpty) return "N/A";
    double total = reviews.fold(0, (sum, item) => sum + item.rating);
    return (total / reviews.length).toStringAsFixed(1);
  }

  Widget _buildReviewCard(Review review) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(child: Text(review.userName.substring(0, 1))),
                const SizedBox(width: 10),
                Expanded(child: Text(review.userName, style: const TextStyle(fontWeight: FontWeight.bold))),
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(review.rating.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            Text(review.comment),
          ],
        ),
      ),
    );
  }
}