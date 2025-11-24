import 'package:flutter/material.dart';
import 'package:match7/models/cart.dart';
import 'package:match7/models/product.dart';
import 'package:match7/screens/cartscreen.dart';
import 'package:provider/provider.dart';

class Productscreen extends StatelessWidget {
  const Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product('Buku'),
      Product('Tali'),
      Product('Laptop'),
      Product('Lampu'),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFEFF3F8), 
      appBar: AppBar(
        title: const Text(
          'Daftar Product',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple, 
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Consumer<Cart>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItem}'),
                  backgroundColor: Colors.orange,
                  isLabelVisible: cart.totalItem > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Cartscreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart),
                    color: Colors.white,
                  ),
                );
              },
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              tileColor: Colors.white,
              title: Text(
                product.nama,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              trailing: IconButton(
                onPressed: () {
                  Provider.of<Cart>(context, listen: false).add(product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${product.nama} ditambahkan ke keranjang'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart),
                color: Colors.deepPurple,
              ),
            ),
          );
        },
      ),
    );
  }
}
