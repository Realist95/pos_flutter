import 'package:pos_flutter/core/local_storage_service.dart';
import 'package:pos_flutter/features/products/domain/entities/product.dart';

class ProductLocalDataSource {
  final LocalStorageService localStorageService;
  ProductLocalDataSource(this.localStorageService);

  static const _productsKey = 'products';

  Future<List<ProductEntity>> getCachedProducts() async {
    final raw = await localStorageService.get(_productsKey);
    if (raw == null) return <ProductEntity>[];
    if (raw is List) {
      return raw
          .whereType<Map<dynamic, dynamic>>()
          .map(
            (item) => ProductEntity(
              id: item['id'].toString(),
              name: item['name'].toString(),
              price: (item['price'] as num).toDouble(),
              imageUrl:
                  item['imageUrl']?.toString() ?? item['image_url']?.toString(),
            ),
          )
          .toList();
    }
    throw StateError('Invalid cached products format');
  }

  Future<ProductEntity?> getCachedProductById(String id) async {
    final cachedProducts = await getCachedProducts();
    for (final product in cachedProducts) {
      if (product.id == id) {
        return product;
      }
    }
    return null;
  }

  Future<void> cacheProducts(List<ProductEntity> products) async {
    final productMaps = products
        .map(
          (product) => {
            'id': product.id,
            'name': product.name,
            'price': product.price,
            'imageUrl': product.imageUrl,
          },
        )
        .toList();
    await localStorageService.save(_productsKey, productMaps);
  }
}
