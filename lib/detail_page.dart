import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final Map<String, String> data;

  const DetailPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Produk")),
      body: ListView(
        children: [
          Image.network(data["image"]!, height: 250, fit: BoxFit.cover),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              data["name"]!,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              data["price"]!,
              style: const TextStyle(fontSize: 18, color: Colors.green),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(data["desc"]!, style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
