import 'package:flutter/material.dart';
import 'package:shop_catalog/utils/formatters.dart';
import 'package:shop_catalog/models/product.dart';
import 'package:shop_catalog/widgets/price_tag.dart';
import 'package:shop_catalog/widgets/rating_badge.dart';

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final inStock = product.stock > 0;
    final brand = product.brand;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.title, style: theme.textTheme.headlineSmall),
        if (brand != null) ...[
          const SizedBox(height: 4),
          Text(brand, style: theme.textTheme.bodyMedium),
        ],
        const SizedBox(height: 12),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            RatingBadge(rating: product.rating),
            Chip(label: Text(formatCategory(product.category))),
            Text(
              inStock ? 'In stock (${product.stock})' : 'Out of stock',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: inStock ? theme.colorScheme.primary : theme.colorScheme.error,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        PriceTag(product: product, large: true),
        const SizedBox(height: 16),
        Text('Description', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(product.description, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}
