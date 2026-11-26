import 'package:flutter/material.dart';

class CashierHomeScreen extends StatelessWidget {
  const CashierHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'RacikRasa - Cashier',
        ),
      ),
      body: const Center(
        child: Text(
          'Selamat Datang Cashier',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}