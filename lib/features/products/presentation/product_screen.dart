import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_event.dart';
import 'product_state.dart';
import 'products_bloc.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('POS Products')),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProductLoaded) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Фильтр',
                      hintText: 'Введите название товара',
                      border: const OutlineInputBorder(),
                      suffixIcon: state.filter.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () => context.read<ProductBloc>().add(
                                FilterProducts(''),
                              ),
                            )
                          : null,
                    ),
                    onChanged: (value) =>
                        context.read<ProductBloc>().add(FilterProducts(value)),
                  ),
                ),
                if (state.pageProducts.isEmpty)
                  const Expanded(
                    child: Center(child: Text('Товары не найдены')),
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.pageProducts.length,
                      itemBuilder: (ctx, index) {
                        final product = state.pageProducts[index];
                        return ListTile(
                          title: Text(product.name),
                          subtitle: Text('\$${product.price}'),
                        );
                      },
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Страница ${state.currentPage + 1} из ${state.totalPages}',
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: state.currentPage > 0
                                ? () => context.read<ProductBloc>().add(
                                    ChangePage(state.currentPage - 1),
                                  )
                                : null,
                          ),
                          IconButton(
                            icon: const Icon(Icons.arrow_forward),
                            onPressed: state.currentPage < state.totalPages - 1
                                ? () => context.read<ProductBloc>().add(
                                    ChangePage(state.currentPage + 1),
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          if (state is ProductError) {
            return Center(child: Text('Ошибка: ${state.message}'));
          }

          return const Center(child: Text('Загрузка...'));
        },
      ),
    );
  }
}
