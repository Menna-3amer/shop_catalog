import 'package:shop_catalog/models/product.dart';

class ProductsResponse {
  const ProductsResponse({required this.products, required this.total});

  factory ProductsResponse.fromJson(Map<String, dynamic> json) {
    final items = json['products'] as List<dynamic>;
    return ProductsResponse(
      products: items
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int,
    );
  }

  final List<Product> products;
  final int total;
}
