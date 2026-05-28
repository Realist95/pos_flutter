import 'package:pos_flutter/features/products/domain/entities/product.dart';

abstract class ProductRepository {
  // Получить все товары
  Future<List<ProductEntity>> getProducts();

  // Сохранить товары в локальном хранилище
  Future<void> saveProducts(List<ProductEntity> products);

  // Получить товар по ID
  Future<ProductEntity> getProductById(String id);

  // Поиск товаров по названию
  Future<List<ProductEntity>> searchProducts(String query);
}
