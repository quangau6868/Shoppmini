import 'package:flutter/material.dart';
import '../data/model/product_model.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductModel product =
    ModalRoute.of(context)!.settings.arguments as ProductModel;

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(product.image, height: 250),
            const SizedBox(height: 20),
            Text(product.title,
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('\$${product.price}',
                style: const TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}
