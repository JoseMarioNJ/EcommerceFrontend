import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/stock_controller.dart';
import 'product_detail_view.dart';


class ProductListView extends StatefulWidget {
  const ProductListView({super.key});

  @override
  State<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends State<ProductListView> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    final stockController =
        Provider.of<StockController>(context, listen: false);
    stockController.fetchProducts().then((_) {
      setState(() => _loading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final stockController = Provider.of<StockController>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Productos')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.75),
              itemCount: stockController.products.length,
              itemBuilder: (context, index) {
                final product = stockController.products[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailView(product: product)));
                  },
                  child: Card(
                    elevation: 3,
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(product.imageUrl,
                              fit: BoxFit.cover),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            children: [
                              Text(product.name,
                                  style:
                                      const TextStyle(fontWeight: FontWeight.bold)),
                              Text('\$${product.price.toStringAsFixed(2)}'),
                              Text('Stock: ${product.stock}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
