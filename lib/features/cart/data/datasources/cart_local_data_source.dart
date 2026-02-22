import 'dart:async';

import '../../../products/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';

abstract class CartLocalDataSource {
  List<CartItem> getCart();
  Future<void> addToCart(Product product, {int quantity = 1});
  Future<void> removeFromCart(String productId);
  Future<void> updateQuantity(String productId, int quantity);
  int getTotalItemsCount();
  Stream<List<CartItem>> watchCart();
}
