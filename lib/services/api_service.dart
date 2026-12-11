import 'package:dio/dio.dart';
import 'package:shop_catalog/models/product_category.dart';
import 'package:shop_catalog/models/products_response.dart';
import 'package:shop_catalog/utils/dio_error_handler.dart';

class ApiService {
  ApiService(this._dio);

  static const String baseUrl = 'https://dummyjson.com';
  static const Duration timeout = Duration(seconds: 15);

  final Dio _dio;

  Future<ProductsResponse> getProducts({
    required int skip,
    required int limit,
    String? category,
    String? query,
  }) {
    final params = <String, dynamic>{'limit': limit, 'skip': skip};
    var path = '/products';

    if (query != null && query.isNotEmpty) {
      path = '/products/search';
      params['q'] = query;
    } else if (category != null) {
      path = '/products/category/$category';
    }

    return _guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: params,
      );
      return ProductsResponse.fromJson(response.data!);
    });
  }

  Future<List<ProductCategory>> getCategories() {
    return _guard(() async {
      final response = await _dio.get<List<dynamic>>('/products/categories');
      return (response.data ?? const <dynamic>[]).map(_parseCategory).toList();
    });
  }

  ProductCategory _parseCategory(dynamic item) {
    if (item is Map<String, dynamic>) return ProductCategory.fromJson(item);
    final slug = item as String;
    return ProductCategory(slug: slug, name: slug);
  }

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw DioErrorHandler.handle(error);
    } on TypeError {
      throw const AppException('Unexpected data received from the server.');
    }
  }
}
