import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context, listen: false);

    final int harga = int.parse(
      widget.product['price'].toString().replaceAll(RegExp(r'[^0-9]'), ''),
    );

    return Scaffold(
      appBar: AppBar(title: Text(widget.product['name'])),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Hero(
                tag: widget.product['name'],
                child: Icon(widget.product['icon'],
                    size: 120, color: Colors.blueGrey),
              ),

              const SizedBox(height: 20),

              Text(
                widget.product['name'],
                style:
                    const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Text(
                "Rp $harga",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.deepOrange,
                ),
              ),

              const SizedBox(height: 20),

              // qty tambah kurang
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle,
                        color: Colors.red, size: 32),
                    onPressed: () {
                      if (qty > 1) setState(() => qty--);
                    },
                  ),
                  Text(
                    qty.toString(),
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle,
                        color: Colors.green, size: 32),
                    onPressed: () {
                      setState(() => qty++);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //TOMBOL TAMBAH KE KERANJANG
                  ElevatedButton.icon(
                    onPressed: () {
                      cart.addItem(widget.product, qty);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "${widget.product['name']} ditambahkan ($qty item)",
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text("Tambah"),
                  ),

                  const SizedBox(width: 12),

                  //TOMBOL BELI
                  ElevatedButton(
                    onPressed: () {
                      final total = harga * qty;

                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Konfirmasi Pembelian'),
                          content: Text(
                              'Beli ${widget.product['name']} x$qty = Rp $total ?'),
                          actions: [
                            TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Batal')),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title: const Text('Berhasil!'),
                                    content: Text(
                                        'Pembelian ${widget.product['name']} ($qty item) sukses.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('OK'),
                                      )
                                    ],
                                  ),
                                );
                              },
                              child: const Text('Beli'),
                            ),
                          ],
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                    ),
                    child: const Text("Beli"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
