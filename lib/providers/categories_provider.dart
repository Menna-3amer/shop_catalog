import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/models/product_category.dart';
import 'package:shop_catalog/providers/service_providers.dart';

class SelectedCategoryNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? slug) => state = slug;
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, String?>(
  SelectedCategoryNotifier.new,
);

final categoriesProvider = FutureProvider<List<ProductCategory>>(
  (ref) => ref.watch(apiServiceProvider).getCategories(),
);
