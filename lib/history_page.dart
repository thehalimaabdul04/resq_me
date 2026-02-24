import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('History'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'History Page (Coming Soon)',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}