import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_flutter/features/products/domain/usecases/product_usecases.dart';

import 'product_state.dart';
import 'product_event.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUseCase getProducts;

  ProductBloc(this.getProducts) : super(ProductInitial()) {
    on<LoadProducts>(_loadProducts);
  }

  Future<void> _loadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    try {
      final products = await getProducts();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
