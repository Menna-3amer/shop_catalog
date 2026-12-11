import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_catalog/models/product.dart';
import 'package:shop_catalog/models/products_response.dart';
import 'package:shop_catalog/providers/categories_provider.dart';
import 'package:shop_catalog/providers/service_providers.dart';
import 'package:shop_catalog/utils/dio_error_handler.dart';

enum ProductsStatus { loading, success, error }

class ProductsState {
  const ProductsState({
    this.status = ProductsStatus.loading,
    this.products = const [],
    this.hasMore = true,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
    this.errorMessage,
  });

  final ProductsStatus status;
  final List<Product> products;
  final bool hasMore;
  final bool isLoadingMore;
  final bool loadMoreFailed;
  final String? errorMessage;

  ProductsState copyWith({
    ProductsStatus? status,
    List<Product>? products,
    bool? hasMore,
    bool? isLoadingMore,
    bool? loadMoreFailed,
  }) {
    return ProductsState(
      status: status ?? this.status,
      products: products ?? this.products,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreFailed: loadMoreFailed ?? this.loadMoreFailed,
      errorMessage: errorMessage,
    );
  }
}

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String query) => state = query;
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

class ProductsNotifier extends Notifier<ProductsState> {
  static const int _pageSize = 20;

  int _requestId = 0;

  @override
  ProductsState build() {
    // Any change in the filters rebuilds this notifier and reloads page one.
    ref.watch(selectedCategoryProvider);
    ref.watch(searchQueryProvider);
    Future.microtask(_fetchFirstPage);
    return const ProductsState();
  }

  Future<void> refresh() => _fetchFirstPage();

  Future<void> retry() {
    state = const ProductsState();
    return _fetchFirstPage();
  }

  Future<void> retryLoadMore() {
    state = state.copyWith(loadMoreFailed: false);
    return loadMore();
  }

  Future<void> loadMore() async {
    final current = state;
    final canLoad = current.status == ProductsStatus.success &&
        current.hasMore &&
        !current.isLoadingMore &&
        !current.loadMoreFailed;
    if (!canLoad) return;

    final requestId = _requestId;
    state = current.copyWith(isLoadingMore: true);

    try {
      final page = await _load(skip: current.products.length);
      if (requestId != _requestId) return;

      final all = [...current.products, ...page.products];
      state = current.copyWith(
        products: all,
        isLoadingMore: false,
        hasMore: page.products.isNotEmpty && all.length < page.total,
      );
    } on AppException {
      if (requestId != _requestId) return;
      state = current.copyWith(isLoadingMore: false, loadMoreFailed: true);
    }
  }

  Future<void> _fetchFirstPage() async {
    final requestId = ++_requestId;

    try {
      final page = await _load(skip: 0);
      if (requestId != _requestId) return;

      state = ProductsState(
        status: ProductsStatus.success,
        products: page.products,
        hasMore: page.products.isNotEmpty && page.products.length < page.total,
      );
    } on AppException catch (error) {
      if (requestId != _requestId) return;
      state = ProductsState(
        status: ProductsStatus.error,
        errorMessage: error.message,
      );
    }
  }

  Future<ProductsResponse> _load({required int skip}) {
    return ref.read(apiServiceProvider).getProducts(
          skip: skip,
          limit: _pageSize,
          category: ref.read(selectedCategoryProvider),
          query: ref.read(searchQueryProvider),
        );
  }
}

final productsProvider = NotifierProvider<ProductsNotifier, ProductsState>(
  ProductsNotifier.new,
);
