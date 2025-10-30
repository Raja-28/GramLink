import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import 'order_tracking_screen.dart'; // <-- 1. Import the new tracking screen

// A simple data model for a cart item.
class CartItem {
  final String name;
  final String imageUrl;
  final double price;
  int quantity;

  CartItem({
    required this.name,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
  });
}

/// A screen that displays the items in the user's shopping cart.
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // In a real app, this cart state would be managed by Riverpod.
  final List<CartItem> _cartItems = [
    CartItem(name: 'Fresh Tomatoes', imageUrl: 'https://placehold.co/600x400/red/white?text=Tomatoes', price: 40.0, quantity: 2),
    CartItem(name: 'Basmati Rice', imageUrl: 'https://placehold.co/600x400/grey/white?text=Rice', price: 120.0, quantity: 1),
  ];

  double get _totalPrice {
    return _cartItems.fold(0, (total, current) => total + (current.price * current.quantity));
  }

  void _incrementQuantity(int index) {
    setState(() {
      _cartItems[index].quantity++;
    });
  }

  void _decrementQuantity(int index) {
    setState(() {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        _cartItems.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: _cartItems.isEmpty
          ? const Center(
        child: Text('Your cart is empty.', style: TextStyle(fontSize: 18)),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _cartItems.length,
        itemBuilder: (context, index) {
          final item = _cartItems[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12.0),
            child: ListTile(
              leading: Image.network(item.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
              title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('₹${item.price.toStringAsFixed(2)}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => _decrementQuantity(index)),
                  Text(item.quantity.toString(), style: const TextStyle(fontSize: 16)),
                  IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => _incrementQuantity(index)),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: _cartItems.isEmpty
          ? null
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total Price:', style: Theme.of(context).textTheme.titleLarge),
                Text('₹${_totalPrice.toStringAsFixed(2)}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Payment Method: Cash on Delivery',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              text: 'Confirm Order',
              // --- 2. UPDATED: onPressed now navigates to the tracking screen ---
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const OrderTrackingScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

