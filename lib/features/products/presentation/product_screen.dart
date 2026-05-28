import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_state.dart';
import 'products_bloc.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('POS Products')),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) return CircularProgressIndicator();
          if (state is ProductLoaded) {
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (ctx, i) => ListTile(
                title: Text(state.products[i].name),
                subtitle: Text('\$${state.products[i].price}'),
              ),
            );
          }
          return Text('Error');
        },
      ),
    );
  }
}
