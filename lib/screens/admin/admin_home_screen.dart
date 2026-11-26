import 'package:flutter/material.dart';


class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RacikRasa - Admin'),
        ),
        body: const Center(
          child: Text(
            'Selamat Datang Admin',
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    }
  }