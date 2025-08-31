import 'package:flutter/material.dart';
import '../helpers.dart';

class MerchantRegisterScreen extends StatelessWidget {
  const MerchantRegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Akun Toko'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Lengkapi Data Tokomu',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            const TextField(decoration: InputDecoration(labelText: 'Nama Toko')),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Email')),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Nomor HP')),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Alamat Toko')),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                showLoadingDialog(context);
                Future.delayed(const Duration(seconds: 2)).then((_) {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pendaftaran berhasil! Silakan login.'), backgroundColor: Colors.green),
                  );
                  Navigator.of(context).pop();
                });
              },
              child: const Text('Daftar Sekarang'),
            )
          ],
        ),
      ),
    );
  }
}