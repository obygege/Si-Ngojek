import 'package:flutter/material.dart';
import '../models.dart';
import 'food_detail_screen.dart';

class CategorizedMenuScreen extends StatelessWidget {
  final String title;
  final bool isFood;
  const CategorizedMenuScreen({super.key, required this.title, required this.isFood});

  Map<String, List<FoodItem>> get _foodData => {
    'Best Seller': const [
        FoodItem(name: 'Sate Ayam', restaurant: 'Sate Khas Senayan', price: 'Rp 35.000', imagePath: 'assets/images/food_sate.jpg', address: 'Jl. Pakubuwono VI No.6', description: 'Sate ayam dengan bumbu kacang khas yang lezat, disajikan dengan lontong atau nasi.', reviews: [
          Review(userName: 'Budi', rating: 4.5, comment: 'Bumbunya mantap!'),
          Review(userName: 'Cici', rating: 5.0, comment: 'Sate terenak yang pernah saya coba.'),
        ]),
        FoodItem(name: 'Ayam Geprek', restaurant: 'Geprek Bensu', price: 'Rp 22.000', imagePath: 'assets/images/food_geprek.jpg', address: 'Jl. Margonda Raya No. 22', description: 'Ayam goreng tepung yang digeprek dengan sambal bawang super pedas.', reviews: [
          Review(userName: 'Asep', rating: 4.0, comment: 'Pedasnya nampol!'),
        ]),
    ],
    'Rating Tertinggi': const [
      FoodItem(name: 'Nasi Goreng', restaurant: 'Nasgor Kebon Sirih', price: 'Rp 28.000', imagePath: 'assets/images/food_nasgor.jpg', address: 'Jl. Kebon Sirih No. 1', description: 'Nasi goreng legendaris dengan bumbu rempah dan daging kambing.', reviews: [
        Review(userName: 'Dewi', rating: 5.0, comment: 'Selalu jadi favorit!'),
      ]),
      FoodItem(name: 'Martabak Manis', restaurant: 'Martabak Orins', price: 'Rp 55.000', imagePath: 'assets/images/food_martabak.jpg', address: 'Jl. Tebet Utara Dalam No. 3', description: 'Martabak manis dengan aneka topping premium, tebal dan lembut.', reviews: [
        Review(userName: 'Budi', rating: 4.8, comment: 'Toppingnya melimpah.'),
      ]),
    ],
  };

  Map<String, List<FoodItem>> get _drinkData => {
    'Paling Populer': const [
        FoodItem(name: 'Es Kopi Susu', restaurant: 'Kopi Kenangan', price: 'Rp 18.000', imagePath: 'assets/images/food_sate.jpg', address: 'Mall Kota Kasablanka', description: 'Perpaduan kopi, susu, dan gula aren yang pas.', reviews: [
          Review(userName: 'Cici', rating: 4.5, comment: 'Kopinya strong!'),
        ]),
        FoodItem(name: 'Boba Brown Sugar', restaurant: 'Chatime', price: 'Rp 25.000', imagePath: 'assets/images/food_nasgor.jpg', address: 'Plaza Indonesia', description: 'Minuman teh susu dengan boba kenyal dan saus gula aren.', reviews: [
          Review(userName: 'Asep', rating: 4.2, comment: 'Bobanya enak.'),
        ]),
    ],
    'Pilihan Sehat': const [
        FoodItem(name: 'Jus Alpukat', restaurant: 'Jus Kode', price: 'Rp 15.000', imagePath: 'assets/images/food_bakso.jpg', address: 'Jl. Kesehatan No. 5', description: 'Jus alpukat segar tanpa tambahan gula berlebih.', reviews: [
          Review(userName: 'Budi', rating: 5.0, comment: 'Segar dan menyehatkan.'),
        ]),
        FoodItem(name: 'Infused Water', restaurant: 'Healthy Drink', price: 'Rp 20.000', imagePath: 'assets/images/food_martabak.jpg', address: 'Jl. Bugar Sehat', description: 'Air mineral dengan rendaman buah-buahan segar.', reviews: []),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final data = isFood ? _foodData : _drinkData;
    final categories = data.keys.toList();

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final items = data[category]!;
          return _buildCategoryRow(context, category, items);
        },
      ),
    );
  }

  Widget _buildCategoryRow(BuildContext context, String title, List<FoodItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return _buildSmallFoodCard(context, items[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSmallFoodCard(BuildContext context, FoodItem food) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => FoodDetailScreen(foodItem: food))),
      child: Container(
        width: 150,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Card(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Image.asset(food.imagePath, width: 150, fit: BoxFit.cover),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(food.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
              )
            ],
          ),
        ),
      ),
    );
  }
}