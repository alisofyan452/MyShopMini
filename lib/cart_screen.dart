import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang"),
        actions: [
          TextButton(
            onPressed: () => cart.toggleEdit(),
            child: Text(
              cart.isEditing ? "Selesai" : "Edit",
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: cart.items.isEmpty
                ? const Center(
                    child: Text("Keranjang masih kosong",
                        style: TextStyle(fontSize: 16)),
                  )
                : ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];

                      final name = item["name"] ?? "Produk";
                      final price = item["price"] ?? 0;
                      final qty = item["qty"] ?? 1;
                      final selected = item["selected"] ?? false;
                      final iconData = item["icon"] ?? Icons.shopping_bag;

                      return Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withValues(alpha: 0.1),
                              blurRadius: 4,
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            // Checkbox
                            GestureDetector(
                              onTap: () => cart.toggleItem(index),
                              child: Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? Colors.green
                                      : Colors.grey.shade300,
                                  shape: BoxShape.circle,
                                ),
                                child: selected
                                    ? const Icon(Icons.check,
                                        color: Colors.white, size: 18)
                                    : null,
                              ),
                            ),

                            const SizedBox(width: 12),

                            // Icon Produk
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                iconData,
                                size: 30,
                                color: Colors.deepOrange,
                              ),
                            ),

                            const SizedBox(width: 12),

                            // Nama + Harga
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(name,
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Rp $price",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.deepOrange,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // EDIT MODE → tampil delete
                            if (cart.isEditing)
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => cart.removeItem(index),
                              )
                            else
                              // NORMAL MODE → tampil qty
                              Row(
                                children: [
                                  IconButton(
                                    icon:
                                        const Icon(Icons.remove_circle_outline),
                                    color: qty > 1 ? Colors.black : Colors.grey,
                                    onPressed: qty > 1
                                        ? () => cart.reduceQty(index)
                                        : null,
                                  ),
                                  Text("$qty",
                                      style: const TextStyle(fontSize: 16)),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline),
                                    onPressed: () => cart.addQty(index),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      );
                    },
                  ),
          ),

          // =======================
          // FOOTER TOTAL + CHECKOUT
          // =======================
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              children: [
                // checkbox pilih semua
                GestureDetector(
                  onTap: () => cart.toggleSelectAll(!cart.selectAll),
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          cart.selectAll ? Colors.green : Colors.grey.shade300,
                    ),
                    child: cart.selectAll
                        ? const Icon(Icons.check, size: 18, color: Colors.white)
                        : null,
                  ),
                ),

                const SizedBox(width: 10),
                const Text("Pilih Semua", style: TextStyle(fontSize: 16)),

                const Spacer(),

                // Total + Checkout
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Total: Rp ${cart.getSelectedTotal()}",
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                SizedBox(
                  width: 140,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: cart.getSelectedTotal() == 0
                        ? null
                        : () {
                            // tambahkan logika checkout
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("Checkout"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
