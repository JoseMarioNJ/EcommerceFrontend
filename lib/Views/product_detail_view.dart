import 'package:flutter/material.dart';
import '../Models/product.dart';

class ProductDetailView extends StatelessWidget {
  final Product product;

  const ProductDetailView({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(product.imageUrl, height: 200),
            const SizedBox(height: 20),
            Text(product.description),
            const SizedBox(height: 10),
            Text('Precio: \$${product.price.toStringAsFixed(2)}'),
            const SizedBox(height: 10),
            Text('Stock disponible: ${product.stock}'),
          ],
        ),
      ),
    );
  }
}
