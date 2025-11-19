import 'package:flutter/material.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  final String category;
  const ProductListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = _generateProducts(category);

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 200,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final p = products[index];

            return GestureDetector(
              onTap: () {
                Navigator.of(context)
                    .push(_createRoute(ProductDetailScreen(product: p)));
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      spreadRadius: 1,
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Hero(
                        tag: p['name'],
                        child:
                            Icon(p['icon'], size: 60, color: Colors.blueGrey)),
                    const SizedBox(height: 12),
                    Text(
                      p['name'],
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      p['price'],
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Route _createRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}

List<Map<String, dynamic>> _generateProducts(String category) {
  switch (category) {
    case 'Makanan':
      return [
        {'icon': Icons.cookie, 'name': 'Roti Coklat', 'price': 'Rp 10.000'},
        {
          'icon': Icons.lunch_dining,
          'name': 'Nasi Kotak',
          'price': 'Rp 15.000'
        },
        {'icon': Icons.cake, 'name': 'Kue Ulangtahun', 'price': 'Rp 50.000'},
      ];
    case 'Minuman':
      return [
        {'icon': Icons.coffee, 'name': 'Kopi Hitam', 'price': 'Rp 12.000'},
        {'icon': Icons.water, 'name': 'Air Mineral', 'price': 'Rp 5.000'},
        {
          'icon': Icons.emoji_food_beverage,
          'name': 'Teh Manis',
          'price': 'Rp 8.000'
        },
      ];
    case 'Elektronik':
      return [
        {
          'icon': Icons.phone_android,
          'name': 'HP Android',
          'price': 'Rp 2.000.000'
        },
        {'icon': Icons.laptop, 'name': 'Laptop', 'price': 'Rp 7.500.000'},
        {'icon': Icons.headphones, 'name': 'Headset', 'price': 'Rp 250.000'},
      ];
    default:
      return [];
  }
}
