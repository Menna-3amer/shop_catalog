import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/providers/categories_provider.dart';
import 'package:shop_catalog/providers/products_provider.dart';
import 'package:shop_catalog/widgets/category_chips.dart';
import 'package:shop_catalog/widgets/empty_view.dart';
import 'package:shop_catalog/widgets/error_view.dart';
import 'package:shop_catalog/widgets/home_app_bar.dart';
import 'package:shop_catalog/widgets/loading_view.dart';
import 'package:shop_catalog/widgets/product_grid.dart';
import 'package:shop_catalog/widgets/search_field.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 300) {
      ref.read(productsProvider.notifier).loadMore();
    }
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      ref.read(selectedCategoryProvider.notifier).select(null);
      ref.read(searchQueryProvider.notifier).setQuery(value.trim());
    });
  }

  void _onSearchCleared() {
    _debounce?.cancel();
    _searchController.clear();
    ref.read(searchQueryProvider.notifier).setQuery('');
  }

  void _onCategoryChanged(String? category) {
    if (category == null) return;
    _debounce?.cancel();
    _searchController.clear();
    ref.read(searchQueryProvider.notifier).setQuery('');
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String?>(
      selectedCategoryProvider,
      (previous, next) => _onCategoryChanged(next),
    );
    final state = ref.watch(productsProvider);

    return Scaffold(
      appBar: const HomeAppBar(),
      body: Column(
        children: [
          SearchField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            onClear: _onSearchCleared,
          ),
          const CategoryChips(),
          Expanded(child: _buildBody(state)),
        ],
      ),
    );
  }

  Widget _buildBody(ProductsState state) {
    final notifier = ref.read(productsProvider.notifier);

    switch (state.status) {
      case ProductsStatus.loading:
        return const LoadingView();
      case ProductsStatus.error:
        return ErrorView(
          message: state.errorMessage ?? 'Something went wrong.',
          onRetry: notifier.retry,
        );
      case ProductsStatus.success:
        if (state.products.isEmpty) {
          return const EmptyView(
            icon: Icons.search_off,
            message: 'No products found.\nTry a different search or category.',
          );
        }
        return ProductGrid(
          products: state.products,
          controller: _scrollController,
          onRefresh: notifier.refresh,
          isLoadingMore: state.isLoadingMore,
          loadMoreFailed: state.loadMoreFailed,
          onRetryLoadMore: notifier.retryLoadMore,
        );
    }
  }
}
