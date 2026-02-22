import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/cart_repository.dart';

class UpdateCartQuantityUseCase {
  UpdateCartQuantityUseCase(this._repository);

  final CartRepository _repository;

  Future<Either<Failure, void>> call(String productId, int quantity) =>
      _repository.updateQuantity(productId, quantity);
}
