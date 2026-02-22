import 'package:equatable/equatable.dart';

import '../../domain/entities/cart_item.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {
  const CartInitial();
}

class CartLoading extends CartState {
  const CartLoading();
}

class CartSuccess extends CartState {
  const CartSuccess(this.items);

  final List<CartItem> items;

  int get totalItems => items.fold(0, (s, i) => s + i.quantity);
  double get totalAmount =>
      items.fold(0.0, (s, i) => s + i.product.price * i.quantity);

  @override
  List<Object?> get props => [items];
}

class CartError extends CartState {
  const CartError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
