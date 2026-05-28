import 'package:pos_flutter/features/products/domain/entities/product.dart';
import 'package:dio/dio.dart';

class ProductRemoteDataSource {
  final Dio dio;
  ProductRemoteDataSource(this.dio);

  Future<List<ProductEntity>> getProducts() async {
    final response = await dio.get('https://dummyjson.com/products');
    if (response.statusCode == 200) {
      return (response.data['products'] as List)
          .map(
            (item) => ProductEntity(
              id: item['id'].toString(),
              name: item['title'].toString(),
              price: item['price'].toDouble(),
              imageUrl: item['imageUrl'] ?? 'https://via.placeholder.com/150',
            ),
          )
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<ProductEntity> getProductById(String id) async {
    // final response = await dio.get('/products/$id');
    throw Exception('Failed to load product');
  }
}
