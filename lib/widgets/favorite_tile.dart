import 'package:flutter/material.dart';
import 'package:shop_catalog/utils/formatters.dart';
import 'package:shop_catalog/models/product.dart';
import 'package:shop_catalog/widgets/favorite_button.dart';
import 'package:shop_catalog/widgets/product_image.dart';

class FavoriteTile extends StatelessWidget {
  const FavoriteTile({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: SizedBox(
          width: 56,
          height: 56,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: ProductImage(url: product.thumbnail),
          ),
        ),
        title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(formatPrice(product.discountedPrice)),
        trailing: FavoriteButton(product: product),
      ),
    );
  }
}
