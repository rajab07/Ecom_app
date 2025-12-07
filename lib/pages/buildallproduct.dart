import 'package:emcommerceapp/models/my_product.dart';
import 'package:emcommerceapp/pages/widgets/productcard.dart';
import 'package:flutter/material.dart';

builAllProduct()=>GridView.builder(gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,
  childAspectRatio: (100/140),
  crossAxisSpacing: 12,
  mainAxisSpacing: 12, ),
  scrollDirection: Axis.vertical,
  itemCount: MyProduct.allProducts.length,
  itemBuilder:(context, index){
    final allProducts=MyProduct.allProducts[index];
    return ProductCard(
      product: allProducts,
    );
  }
  );