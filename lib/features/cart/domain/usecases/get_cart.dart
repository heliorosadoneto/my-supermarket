import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class GetCartUseCase {
  GetCartUseCase(this._repository);

  final CartRepository _repository;

  Future<Either<Failure, List<CartItem>>> call() => _repository.getCart();
}
