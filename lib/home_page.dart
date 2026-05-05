import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, String>> products = [
    {
      "name": "Apel",
      "price": "Rp 15.000",
      "image": "https://picsum.photos/200?1",
      "desc": "Apel segar berkualitas tinggi",
    },
    {
      "name": "Pisang",
      "price": "Rp 12.000",
      "image": "https://picsum.photos/200?2",
      "desc": "Pisang manis dan sehat",
    },
    {
      "name": "Susu",
      "price": "Rp 20.000",
      "image": "https://picsum.photos/200?3",
      "desc": "Susu segar bergizi",
    },
    {
      "name": "Alpukat",
      "price": "Rp 18.000",
      "image": "https://picsum.photos/200?4",
      "desc": "Alpukat lembut dan lezat",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Produk"), centerTitle: true),
      body: Column(
        children: [
          // 🔷 Banner
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Promo Spesial!",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                Icon(Icons.shopping_cart, color: Colors.white),
              ],
            ),
          ),

          // 🔷 Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final item = products[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DetailPage(data: item)),
                    );
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🔷 Gambar
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.network(
                            item["image"]!,
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        // 🔷 Nama
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            item["name"]!,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),

                        // 🔷 Harga
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(item["price"]!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
