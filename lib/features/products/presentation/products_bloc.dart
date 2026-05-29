import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_flutter/features/products/domain/entities/product.dart';
import 'package:pos_flutter/features/products/domain/usecases/product_usecases.dart';

import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUseCase getProducts;
  static const int _pageSize = 10;

  ProductBloc(this.getProducts) : super(const ProductInitial()) {
    on<LoadProducts>(_loadProducts);
    on<FilterProducts>(_filterProducts);
    on<ChangePage>(_changePage);
  }

  Future<void> _loadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoading());
    try {
      final products = await getProducts();
      emit(_buildLoadedState(products, filter: '', page: 0));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  void _filterProducts(FilterProducts event, Emitter<ProductState> emit) {
    final currentState = state;
    if (currentState is! ProductLoaded) return;

    final filter = event.query.trim();
    final filteredProducts = filter.isEmpty
        ? currentState.allProducts
        : currentState.allProducts
              .where(
                (product) =>
                    product.name.toLowerCase().contains(filter.toLowerCase()),
              )
              .toList();

    emit(
      _buildLoadedState(
        currentState.allProducts,
        filter: filter,
        page: 0,
        filteredProducts: filteredProducts,
      ),
    );
  }

  void _changePage(ChangePage event, Emitter<ProductState> emit) {
    final currentState = state;
    if (currentState is! ProductLoaded) return;

    final pageIndex = event.pageIndex.clamp(0, currentState.totalPages - 1);
    emit(
      _buildLoadedState(
        currentState.allProducts,
        filter: currentState.filter,
        page: pageIndex,
        filteredProducts: currentState.filteredProducts,
      ),
    );
  }

  ProductLoaded _buildLoadedState(
    List<ProductEntity> allProducts, {
    required String filter,
    required int page,
    List<ProductEntity>? filteredProducts,
  }) {
    final normalizedFilter = filter.trim();
    final filtered =
        filteredProducts ??
        (normalizedFilter.isEmpty
            ? allProducts
            : allProducts
                  .where(
                    (product) => product.name.toLowerCase().contains(
                      normalizedFilter.toLowerCase(),
                    ),
                  )
                  .toList());

    final totalPages = filtered.isEmpty
        ? 1
        : (filtered.length / _pageSize).ceil();
    final currentPage = page.clamp(0, totalPages - 1);
    final startIndex = currentPage * _pageSize;
    final endIndex = (startIndex + _pageSize).clamp(0, filtered.length);
    final pageProducts = filtered.sublist(startIndex, endIndex);

    return ProductLoaded(
      allProducts: allProducts,
      filteredProducts: filtered,
      pageProducts: pageProducts,
      filter: normalizedFilter,
      currentPage: currentPage,
      pageSize: _pageSize,
      totalPages: totalPages,
    );
  }
}
