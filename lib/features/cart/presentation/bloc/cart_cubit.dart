import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cart_item.dart';
import '../../domain/usecases/add_to_cart.dart';
import '../../domain/usecases/get_cart.dart';
import '../../domain/usecases/update_cart_quantity.dart';
import '../../domain/usecases/watch_cart.dart';
import '../../../products/domain/entities/product.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(
    this._getCart,
    this._addToCart,
    this._updateQuantity,
    this._watchCart,
  ) : super(const CartInitial()) {
    _subscription = _watchCart().listen((items) {
      emit(CartSuccess(items));
    });
  }

  final GetCartUseCase _getCart;
  final AddToCartUseCase _addToCart;
  final UpdateCartQuantityUseCase _updateQuantity;
  final WatchCartUseCase _watchCart;
  StreamSubscription<List<CartItem>>? _subscription;

  Future<void> loadCart() async {
    emit(const CartLoading());
    final result = await _getCart();
    result.fold(
      (f) => emit(CartError(f.message ?? 'Erro')),
      (items) => emit(CartSuccess(items)),
    );
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    final result = await _addToCart(product, quantity: quantity);
    result.fold(
      (f) => emit(CartError(f.message ?? 'Erro ao adicionar')),
      (_) {},
    );
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    final result = await _updateQuantity(productId, quantity);
    result.fold(
      (f) => emit(CartError(f.message ?? 'Erro')),
      (_) {},
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
