import 'package:flutter/material.dart';
import '../helpers.dart';
import 'merchant_dashboard_screen.dart';
import 'merchant_register_screen.dart';

class MerchantLoginScreen extends StatelessWidget {
  const MerchantLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Login Merchant'),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),
             Icon(Icons.storefront, size: 80, color: Colors.lightBlue.shade400),
            const SizedBox(height: 20),
            const Text(
              'Selamat Datang, Mitra!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
             const SizedBox(height: 8),
            Text(
              'Masuk untuk mengelola tokomu',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 40),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Email Toko',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 20),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                showLoadingDialog(context);
                Future.delayed(const Duration(seconds: 2)).then((_) {
                  Navigator.of(context).pop();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MerchantDashboardScreen()),
                  );
                });
              },
              child: const Text('Login'),
            ),
            const SizedBox(height: 20),
             Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 const Text("Belum punya akun toko?"),
                 TextButton(
                   onPressed: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (context) => const MerchantRegisterScreen()),
                     );
                   },
                   child: Text(
                     'Daftar di sini',
                     style: TextStyle(
                       fontWeight: FontWeight.bold,
                       color: Colors.lightBlue.shade400,
                     ),
                   ),
                 ),
               ],
             ),
          ],
        ),
      ),
    );
  }
}