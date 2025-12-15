import 'package:flutter/material.dart';
import 'package:shopmini/features/product/data/model/product_model.dart';
import 'package:shopmini/features/product/data/services/product_api_service.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final ProductApiService _service = ProductApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          )
        ],
      ),
      body: FutureBuilder<List<ProductModel>>(
        future: _service.fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No products'));
          }

          final products = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index];
              return GestureDetector(
                onTap: () =>
                    Navigator.pushNamed(context, '/product', arguments: p),
                child: Card(
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(p.image, fit: BoxFit.contain),
                      ),
                      Text(
                        p.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text('\$${p.price}'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
