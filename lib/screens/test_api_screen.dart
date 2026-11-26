
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class TestApiScreen extends StatefulWidget {
  const TestApiScreen({super.key});

  @override
  State<TestApiScreen> createState() => _TestApiScreenState();
}

class _TestApiScreenState extends State<TestApiScreen> {
  String result = 'Belum ada data';

  Future<void> getProducts() async {
    try {
      final data = await ApiService.get('products');

      setState(() {
        result = data.toString();
      });
    } catch (e) {
      setState(() {
        result = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tes API RacikRasa')),

      body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
         onPressed: getProducts,
          child: const Text('Ambil Data Produk'),
        ),
       const SizedBox(height: 20),
       Text(result),
    ],
  ),
),

    );
  }
}
