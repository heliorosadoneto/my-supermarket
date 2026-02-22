import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/search_products.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._getProducts, this._searchProducts)
      : super(const ProductsInitial());

  final GetProductsUseCase _getProducts;
  final SearchProductsUseCase _searchProducts;

  Future<void> loadProducts() async {
    emit(const ProductsLoading());
    final result = await _getProducts();
    result.fold(
      (f) => emit(ProductsError(f.message ?? 'Erro ao carregar')),
      (products) => emit(ProductsSuccess(products)),
    );
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      await loadProducts();
      return;
    }
    emit(const ProductsLoading());
    final result = await _searchProducts(query);
    result.fold(
      (f) => emit(ProductsError(f.message ?? 'Erro na busca')),
      (products) => emit(ProductsSuccess(products, query: query)),
    );
  }
}
