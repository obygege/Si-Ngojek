import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import '../models.dart';

enum OrderState { initial, searching, driversFound }

class OrderOjekScreen extends StatefulWidget {
  final String? orderDetail;
  const OrderOjekScreen({super.key, this.orderDetail});

  @override
  State<OrderOjekScreen> createState() => _OrderOjekScreenState();
}

class _OrderOjekScreenState extends State<OrderOjekScreen> {
  OrderState _currentState = OrderState.initial;
  List<Driver> _drivers = [];

  final List<Driver> _dummyDrivers = [
    const Driver(name: 'Asep Sunandar', vehicle: 'Honda Beat - B 1234 ABC', distance: '250 m', profileImage: 'assets/images/driver1.png'),
    const Driver(name: 'Budi Santoso', vehicle: 'Yamaha NMAX - D 5678 EFG', distance: '400 m', profileImage: 'assets/images/driver2.png'),
    const Driver(name: 'Cici Paramida', vehicle: 'Honda Vario - F 9101 HIJ', distance: '750 m', profileImage: 'assets/images/driver3.png'),
  ];
  
  void _startSearch() {
    setState(() {
      _currentState = OrderState.searching;
    });

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _drivers = _dummyDrivers;
          _currentState = OrderState.driversFound;
        });
      }
    });
  }

  void _showLocationPicker() {
    showDialog(
      context: context,
      builder: (context) {
        Offset? markerPosition;
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppBar(
                    title: const Text('Tentukan Lokasi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    centerTitle: true,
                    automaticallyImplyLeading: false,
                    actions: [
                      IconButton(onPressed: () => Navigator.of(context).pop(), icon: const Icon(Icons.close))
                    ],
                  ),
                  SizedBox(
                    height: 300,
                    child: Stack(
                      children: [
                        GestureDetector(
                          onTapUp: (details) {
                              setDialogState(() {
                                markerPosition = details.localPosition;
                              });
                          },
                          child: PhotoView(
                            imageProvider: const AssetImage("assets/images/map_placeholder.png"),
                            minScale: PhotoViewComputedScale.contained,
                            maxScale: PhotoViewComputedScale.covered * 2,
                          ),
                        ),
                        if (markerPosition != null)
                          Positioned(
                            left: markerPosition!.dx - 15,
                            top: markerPosition!.dy - 30,
                            child: const Icon(Icons.location_on, color: Colors.red, size: 30),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton(onPressed: () {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                         const SnackBar(content: Text('Lokasi tujuan berhasil ditetapkan!'), backgroundColor: Colors.green),
                        );
                        _startSearch();
                    }, child: const Text('Pilih Lokasi Ini')),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final String title = widget.orderDetail != null ? 'Pesan ${widget.orderDetail}' : 'Pesan Ngojek';

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 250,
            child: Image.asset('assets/images/map_placeholder.png', fit: BoxFit.cover),
          ),
          Expanded(
            child: _buildContentByState(),
          ),
        ],
      ),
    );
  }
  
  Widget _buildContentByState() {
    switch (_currentState) {
      case OrderState.initial:
        return _buildInitialState();
      case OrderState.searching:
        return _buildSearchingState();
      case OrderState.driversFound:
        return _buildDriversFoundState();
    }
  }

  Widget _buildInitialState() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.search),
            label: const Text('Tentukan Lokasi Tujuan'),
            onPressed: _showLocationPicker,
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            icon: const Icon(Icons.my_location),
            label: const Text('Tetapkan Lokasi Saya'),
             onPressed: () {
               ScaffoldMessenger.of(context).showSnackBar(
                 const SnackBar(content: Text('Lokasi saat ini berhasil ditetapkan!'), backgroundColor: Colors.green),
               );
               _startSearch();
             },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.lightBlue.shade400,
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: BorderSide(color: Colors.lightBlue.shade400)
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 20),
          Text('Mencari Driver Terdekat...', style: TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildDriversFoundState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            widget.orderDetail != null ? 'Pilih Driver Untuk Mengantar Pesanan:' : 'Driver Terdekat Ditemukan:',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _drivers.length,
            itemBuilder: (context, index) {
              return _buildDriverCard(_drivers[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDriverCard(Driver driver) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(driver.profileImage),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(driver.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(driver.vehicle, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Text(driver.distance, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}