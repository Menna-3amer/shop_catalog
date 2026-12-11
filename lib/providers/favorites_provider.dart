import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/models/product.dart';
import 'package:shop_catalog/providers/service_providers.dart';

class FavoritesNotifier extends Notifier<List<Product>> {
  @override
  List<Product> build() => ref.read(storageServiceProvider).loadFavorites();

  Future<void> toggle(Product product) async {
    final exists = state.any((item) => item.id == product.id);
    state = exists
        ? state.where((item) => item.id != product.id).toList()
        : [...state, product];
    await ref.read(storageServiceProvider).saveFavorites(state);
  }
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, List<Product>>(
  FavoritesNotifier.new,
);
