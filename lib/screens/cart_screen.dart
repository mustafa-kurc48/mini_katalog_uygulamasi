import 'package:flutter/material.dart';
import '../models/cart_manager.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Singleton instance'ı burada tanımlamak daha temiz bir yaklaşımdır
  final CartManager cart = CartManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Cart", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // Sepet boşsa farklı, doluysa farklı arayüz gösterimi
      body: cart.items.isEmpty
          ? _buildEmptyCart()
          : _buildCartList(),
    );
  }

  // BOŞ SEPET ARAYÜZÜ (Görseldeki 4. ekran)
  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 20),
          const Text("Your cart is empty", style: TextStyle(fontSize: 18, color: Colors.grey)),
        ],
      ),
    );
  }

  // DOLU SEPET ARAYÜZÜ (Görseldeki 3. ekran)
  Widget _buildCartList() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: cart.items.length,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (context, index) {
              final item = cart.items[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                elevation: 0,
                color: Colors.grey[50],
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(item.image, width: 60, height: 60, fit: BoxFit.contain),
                  ),
                  title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, 
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("${item.price} TL", style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
                  // EKSİ BUTONU: setState ile sarmalandığı için anında günceller
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                    onPressed: () {
                      setState(() {
                        cart.removeFromCart(item);
                      });
                    },
                  ),
                ),
              );
            },
          ),
        ),
        
        // ALT BÖLÜM: TOTAL VE CHECKOUT
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Total", style: TextStyle(fontSize: 18, color: Colors.grey)),
                  Text("${cart.totalPrice.toStringAsFixed(2)} TL", 
                       style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    if (cart.items.isNotEmpty) {
                      _showSuccessDialog();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text("Checkout", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
        content: const Text("Order placed successfully!\nThank you for your purchase.", textAlign: TextAlign.center),
        actions: [
          Center(
            child: TextButton(
              onPressed: () {
                setState(() {
                  cart.clearCart();
                });
                Navigator.pop(context); // Dialog'u kapat
                Navigator.pop(context); // Ana sayfaya dön
              },
              child: const Text("Perfect!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}