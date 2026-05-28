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
  final List<dynamic> products; // Список товаров

  const ProductLoaded(this.products);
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
