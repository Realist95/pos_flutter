import 'package:pos_flutter/features/products/domain/entities/product.dart';
import 'package:pos_flutter/features/products/domain/repositories/product_repository.dart';

import 'product_local_datasource.dart';
import 'product_remote_datasource.dart';

/// Конкретная реализация репозитория товаров (Data Layer)
class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<ProductEntity>> getProducts() async {
    try {
      final remoteProducts = await remoteDataSource.getProducts();
      await localDataSource.cacheProducts(remoteProducts);
      return remoteProducts;
    } catch (error) {
      final cachedProducts = await localDataSource.getCachedProducts();
      if (cachedProducts.isNotEmpty) {
        return cachedProducts;
      }
      rethrow;
    }
  }

  @override
  Future<void> saveProducts(List<ProductEntity> products) async {
    await localDataSource.cacheProducts(products);
  }

  @override
  Future<ProductEntity> getProductById(String id) async {
    try {
      return await remoteDataSource.getProductById(id);
    } catch (_) {
      final cachedProduct = await localDataSource.getCachedProductById(id);
      if (cachedProduct != null) {
        return cachedProduct;
      }
      rethrow;
    }
  }

  @override
  Future<List<ProductEntity>> searchProducts(String query) async {
    if (query.isEmpty) {
      return getProducts();
    }

    final products = await getProducts();
    return products
        .where(
          (product) => product.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }
}
