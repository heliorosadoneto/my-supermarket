import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class WatchCartUseCase {
  WatchCartUseCase(this._repository);

  final CartRepository _repository;

  Stream<List<CartItem>> call() => _repository.watchCart();
}
