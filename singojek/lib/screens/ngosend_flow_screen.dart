import 'package:flutter/material.dart';
import 'order_ojek_screen.dart';

class NgoSendFlowScreen extends StatefulWidget {
  const NgoSendFlowScreen({super.key});

  @override
  State<NgoSendFlowScreen> createState() => _NgoSendFlowScreenState();
}

class _NgoSendFlowScreenState extends State<NgoSendFlowScreen> {
  int _currentStep = 0;
  String _pickupLocation = "Belum Ditentukan";
  String _destinationLocation = "Belum Ditentukan";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kirim Barang (Ngosend)")),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep == 0 && _pickupLocation == "Belum Ditentukan") {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tentukan lokasi jemput dulu!'), backgroundColor: Colors.red));
            return;
          }
           if (_currentStep == 1 && _destinationLocation == "Belum Ditentukan") {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tentukan lokasi tujuan dulu!'), backgroundColor: Colors.red));
            return;
          }
          if (_currentStep < 1) {
            setState(() => _currentStep += 1);
          } else {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const OrderOjekScreen(orderDetail: 'Ngosend Paket')));
          }
        },
        onStepCancel: _currentStep == 0 ? null : () => setState(() => _currentStep -= 1),
        steps: [
          Step(
            title: const Text('Lokasi Jemput'),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Lokasi Jemput: $_pickupLocation", style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  icon: const Icon(Icons.my_location),
                  label: const Text("Gunakan Lokasi Saat Ini"),
                  onPressed: () => setState(() => _pickupLocation = "Lokasi Saya (Simulasi)"),
                )
              ],
            ),
            isActive: _currentStep >= 0,
            state: _pickupLocation != "Belum Ditentukan" ? StepState.complete : StepState.indexed,
          ),
          Step(
            title: const Text('Lokasi Tujuan'),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Lokasi Tujuan: $_destinationLocation", style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  icon: const Icon(Icons.search),
                  label: const Text("Pilih Lokasi di Peta"),
                  onPressed: () => setState(() => _destinationLocation = "Tujuan Peta (Simulasi)")
                )
              ],
            ),
            isActive: _currentStep >= 1,
            state: _destinationLocation != "Belum Ditentukan" ? StepState.complete : StepState.indexed,
          ),
        ],
      ),
    );
  }
}