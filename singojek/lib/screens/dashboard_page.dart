import 'dart:async';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'belanja_category_screen.dart';
import 'categorized_menu_screen.dart';
import 'merchant_login_screen.dart';
import 'ngosend_flow_screen.dart';
import 'order_ojek_screen.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final PageController _pageController = PageController();
  final AuthService _authService = AuthService();
  List<dynamic> _banners = [];
  bool _isLoadingBanners = true;
  Timer? _sliderTimer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _fetchBanners();
  }

  void _fetchBanners() async {
    try {
      final bannersData = await _authService.getBanners();
      if (mounted) {
        setState(() {
          _banners = bannersData;
          _isLoadingBanners = false;
        });
        _startSliderTimer();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingBanners = false;
        });
      }
    }
  }

  void _startSliderTimer() {
    if (_banners.length > 1) {
      _sliderTimer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }
        if (_currentPage < _banners.length - 1) {
          _currentPage++;
        } else {
          _currentPage = 0;
        }
        if (_pageController.hasClients) {
          _pageController.animateToPage(
            _currentPage,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeIn,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _sliderTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: TextField(
          decoration: InputDecoration(
            hintText: 'Cari layanan, tujuan, & makanan',
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            filled: true,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
            fillColor: Colors.grey.shade200,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          SizedBox(
            height: 150,
            child: _isLoadingBanners
                ? const Center(child: CircularProgressIndicator())
                : _banners.isEmpty
                    ? Center(
                        child: Text(
                          'Gagal memuat banner atau banner kosong.',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      )
                    : PageView.builder(
                        controller: _pageController,
                        itemCount: _banners.length,
                        itemBuilder: (context, index) {
                          final banner = _banners[index];
                          return _buildPromoBanner(
                              banner['image_url'], banner['title']);
                        },
                      ),
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 1,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildInfoItem(
                      Icons.account_balance_wallet, 'Saldo Anda', 'Rp 120.000'),
                  _buildInfoItem(Icons.payment, 'Bayar', ''),
                  _buildInfoItem(Icons.add_card, 'Top Up', ''),
                  _buildInfoItem(Icons.apps, 'Lainnya', ''),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.85,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderOjekScreen()));
                },
                child: _buildServiceItem(
                    Icons.two_wheeler, 'Ngojek', Colors.green.shade400),
              ),
              GestureDetector(
                onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context) => const CategorizedMenuScreen(title: 'Pesan Makanan', isFood: true)));
                },
                child: _buildServiceItem(Icons.fastfood, 'Ngofood', Colors.red.shade400)),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderOjekScreen(orderDetail: 'Ngocar')));
                },
                child: _buildServiceItem(
                    Icons.directions_car, 'Ngocar', Colors.blue.shade400)),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const NgoSendFlowScreen()));
                },
                child: _buildServiceItem(
                    Icons.inventory_2, 'Ngosend', Colors.orange.shade400)),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CategorizedMenuScreen(title: 'Pesan Makanan', isFood: true)));
                },
                child: _buildServiceItem(
                    Icons.restaurant_menu, 'Makanan', Colors.pink.shade300)),
              GestureDetector(
                onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context) => const CategorizedMenuScreen(title: 'Pesan Minuman', isFood: false)));
                },
                child: _buildServiceItem(
                    Icons.local_bar, 'Minuman', Colors.purple.shade300)),
              GestureDetector(
                onTap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context) => const BelanjaCategoryScreen()));
                },
                child: _buildServiceItem(
                    Icons.shopping_bag, 'Belanja', Colors.teal.shade300)),
              GestureDetector(
                 onTap: () {
                   Navigator.push(
                     context,
                     MaterialPageRoute(builder: (context) => const MerchantLoginScreen()),
                   );
                 },
                child: _buildServiceItem(
                    Icons.storefront, 'Merchant', Colors.grey.shade500)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner(String imageUrl, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.45),
            BlendMode.darken,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.lightBlue.shade400, size: 30),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        if (value.isNotEmpty) Text(value, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildServiceItem(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 8),
        Flexible(
          child: Text(
            label,
            style: const TextStyle(fontSize: 11),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}