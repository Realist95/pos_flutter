import 'package:pos_flutter/features/products/domain/entities/product.dart';

abstract class ProductState {
  const ProductState();
}

/// Начальное состояние
class ProductInitial extends ProductState {
  const ProductInitial();
}

/// Загрузка товаров
class ProductLoading extends ProductState {
  const ProductLoading();
}

/// Товары успешно загружены
class ProductLoaded extends ProductState {
  final List<ProductEntity> allProducts;
  final List<ProductEntity> filteredProducts;
  final List<ProductEntity> pageProducts;
  final String filter;
  final int currentPage;
  final int pageSize;
  final int totalPages;

  const ProductLoaded({
    required this.allProducts,
    required this.filteredProducts,
    required this.pageProducts,
    required this.filter,
    required this.currentPage,
    required this.pageSize,
    required this.totalPages,
  });
}

/// Ошибка загрузки товаров
class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);
}

/// Товар успешно загружен (детальный вид)
class ProductDetailLoaded extends ProductState {
  final dynamic product;

  const ProductDetailLoaded(this.product);
}

/// Загрузка категорий
class CategoriesLoading extends ProductState {
  const CategoriesLoading();
}

/// Категории успешно загружены
class CategoriesLoaded extends ProductState {
  final List<String> categories;

  const CategoriesLoaded(this.categories);
}

/// Ошибка загрузки категорий
class CategoriesError extends ProductState {
  final String message;

  const CategoriesError(this.message);
}

/// Поиск товаров
class ProductSearching extends ProductState {
  const ProductSearching();
}

/// Результаты поиска получены
class ProductSearchResults extends ProductState {
  final List<dynamic> results;

  const ProductSearchResults(this.results);
}

/// Ошибка поиска
class ProductSearchError extends ProductState {
  final String message;

  const ProductSearchError(this.message);
}
