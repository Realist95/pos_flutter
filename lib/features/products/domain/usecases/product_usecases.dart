import 'package:pos_flutter/features/products/domain/entities/product.dart';
import 'package:pos_flutter/features/products/domain/repositories/product_repository.dart';

// Получить все товары
class GetProductsUseCase {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  /// Вызов use case
  Future<List<ProductEntity>> call() {
    return repository.getProducts();
  }
}

// Получить товар по ID
class GetProductByIdUseCase {
  final ProductRepository repository;

  GetProductByIdUseCase(this.repository);

  Future<ProductEntity> call(String id) {
    return repository.getProductById(id);
  }
}

// Поиск товаров
class SearchProductsUseCase {
  final ProductRepository repository;

  SearchProductsUseCase(this.repository);

  Future<List<ProductEntity>> call(String query) {
    if (query.isEmpty) {
      return repository.getProducts();
    }
    return repository.searchProducts(query);
  }
}
