import 'package:flutter/material.dart';

class ListviewSparateHorizontal extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {'name': 'Laptop', 'price': 1500000, 'icon': Icons.laptop},
    {'name': 'Phone', 'price': 900000, 'icon': Icons.phone_android},
    {'name': 'Tablet', 'price': 1000000, 'icon': Icons.tablet},
    {'name': 'Watch', 'price': 180000, 'icon': Icons.watch},
    {'name': 'Headphone', 'price': 200000, 'icon': Icons.headphones},
  ];
  ListviewSparateHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard"), actions: const []),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Product",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final product = products[index];

                return Container(
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        product['icon'],
                        size: 30,
                        color: Colors.blue,
                      ),
                      SizedBox(height: 12),
                      Text(product['name'],
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Rp ${product['price'] ~/ 1000}K",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.w600
                        ),),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: 16);
              },
              itemCount: products.length,
            ),
          ),
        ],
      ),
    );
  }
}
