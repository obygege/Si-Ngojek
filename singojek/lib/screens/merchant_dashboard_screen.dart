import 'package:flutter/material.dart';
import 'merchant_home_page.dart';

class MerchantDashboardScreen extends StatefulWidget {
  const MerchantDashboardScreen({super.key});

  @override
  State<MerchantDashboardScreen> createState() => _MerchantDashboardScreenState();
}

class _MerchantDashboardScreenState extends State<MerchantDashboardScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    MerchantHomePage(),
    Center(child: Text("Halaman Notifikasi")),
    Center(child: Text("Halaman Chat Driver")),
    Center(child: Text("Halaman Profil Toko")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.lightBlue.shade400,
        unselectedItemColor: Colors.grey.shade500,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifikasi'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat Driver'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Profil Toko'),
        ],
      ),
    );
  }
}