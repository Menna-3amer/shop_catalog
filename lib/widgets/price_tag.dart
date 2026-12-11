import 'package:flutter/material.dart';
import 'package:shop_catalog/utils/formatters.dart';
import 'package:shop_catalog/models/product.dart';

class PriceTag extends StatelessWidget {
  const PriceTag({super.key, required this.product, this.large = false});

  final Product product;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseStyle =
        large ? theme.textTheme.headlineSmall : theme.textTheme.titleMedium;
    final priceStyle = baseStyle?.copyWith(color: theme.colorScheme.primary);
    final hasDiscount = product.discountPercentage > 0;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.end,
      spacing: 6,
      children: [
        Text(formatPrice(product.discountedPrice), style: priceStyle),
        if (hasDiscount)
          Text(
            formatPrice(product.price),
            style: theme.textTheme.bodySmall?.copyWith(
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }
}
