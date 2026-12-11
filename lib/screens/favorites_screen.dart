import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_catalog/router/app_router.dart';
import 'package:shop_catalog/providers/favorites_provider.dart';
import 'package:shop_catalog/widgets/empty_view.dart';
import 'package:shop_catalog/widgets/favorite_tile.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.isEmpty
          ? const EmptyView(
              icon: Icons.favorite_border,
              message: 'No favorites yet.\nTap the heart on a product to save it.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final product = favorites[index];
                return FavoriteTile(
                  key: ValueKey(product.id),
                  product: product,
                  onTap: () => context.push(
                    AppRoutes.product(product.id),
                    extra: product,
                  ),
                );
              },
            ),
    );
  }
}
