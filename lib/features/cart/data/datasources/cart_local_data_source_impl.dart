import 'dart:async';

import '../../../products/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';
import 'cart_local_data_source.dart';

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final List<CartItem> _items = [];
  final _controller = StreamController<List<CartItem>>.broadcast();

  void _notify() {
    _controller.add(List.from(_items));
  }

  @override
  List<CartItem> getCart() => List.unmodifiable(_items);

  @override
  Future<void> addToCart(Product product, {int quantity = 1}) async {
    final i = _items.indexWhere((e) => e.product.id == product.id);
    if (i >= 0) {
      _items[i] = _items[i].copyWith(quantity: _items[i].quantity + quantity);
    } else {
      _items.add(CartItem(product: product, quantity: quantity));
    }
    _notify();
  }

  @override
  Future<void> removeFromCart(String productId) async {
    _items.removeWhere((e) => e.product.id == productId);
    _notify();
  }

  @override
  Future<void> updateQuantity(String productId, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(productId);
      return;
    }
    final i = _items.indexWhere((e) => e.product.id == productId);
    if (i >= 0) _items[i] = _items[i].copyWith(quantity: quantity);
    _notify();
  }

  @override
  int getTotalItemsCount() =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  @override
  Stream<List<CartItem>> watchCart() async* {
    yield List.unmodifiable(_items);
    yield* _controller.stream.map((l) => List.unmodifiable(l));
  }
}
