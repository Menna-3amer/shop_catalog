import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/models/product.dart';
import 'package:shop_catalog/providers/favorites_provider.dart';

class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(
      favoritesProvider.select(
        (items) => items.any((item) => item.id == product.id),
      ),
    );
    final scheme = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: () => ref.read(favoritesProvider.notifier).toggle(product),
      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
      visualDensity: VisualDensity.compact,
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? scheme.error : null,
      ),
    );
  }
}
