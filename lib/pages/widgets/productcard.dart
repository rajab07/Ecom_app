import 'package:emcommerceapp/models/product.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey.withOpacity(0.1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Row(
            children: [
              Icon(Icons.favorite_border_outlined, color: Colors.red),
            ],
          ),
          SizedBox(
            height: 130,
            width: 130,
            child: Image.asset(
              product.image,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
