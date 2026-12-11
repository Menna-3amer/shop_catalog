import 'package:flutter/material.dart';
import 'package:shop_catalog/models/product.dart';
import 'package:shop_catalog/widgets/favorite_button.dart';
import 'package:shop_catalog/widgets/image_gallery.dart';
import 'package:shop_catalog/widgets/product_info.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [FavoriteButton(product: product)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ImageGallery(
              images: product.galleryImages,
              heroTag: 'product-${product.id}',
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ProductInfo(product: product),
            ),
          ],
        ),
      ),
    );
  }
}
