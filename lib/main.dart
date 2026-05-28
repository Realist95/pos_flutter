import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_flutter/core/sqlite_storage_service.dart';
import 'package:pos_flutter/features/products/data/product_local_datasource.dart';
import 'package:pos_flutter/features/products/data/product_remote_datasource.dart';
import 'package:pos_flutter/features/products/data/product_repository_impl.dart';
import 'package:pos_flutter/features/products/domain/usecases/product_usecases.dart';
import 'package:pos_flutter/features/products/presentation/product_event.dart';
import 'package:pos_flutter/features/products/presentation/product_screen.dart';
import 'package:pos_flutter/features/products/presentation/products_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final localStorage = SqliteStorageService();
  await localStorage.initialize();

  final repository = ProductRepositoryImpl(
    remoteDataSource: ProductRemoteDataSource(Dio()),
    localDataSource: ProductLocalDataSource(localStorage),
  );

  final getProductsUseCase = GetProductsUseCase(repository);

  runApp(MyApp(getProductsUseCase: getProductsUseCase));
}

class MyApp extends StatelessWidget {
  final GetProductsUseCase getProductsUseCase;

  const MyApp({super.key, required this.getProductsUseCase});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'POS TERMINAL',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => ProductBloc(getProductsUseCase)..add(LoadProducts()),
        child: const ProductScreen(),
      ),
    );
  }
}
