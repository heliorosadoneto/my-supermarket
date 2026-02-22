import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../products/domain/entities/product.dart';
import '../repositories/cart_repository.dart';

class AddToCartUseCase {
  AddToCartUseCase(this._repository);

  final CartRepository _repository;

  Future<Either<Failure, void>> call(Product product, {int quantity = 1}) =>
      _repository.addToCart(product, quantity: quantity);
}
