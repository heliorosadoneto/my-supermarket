import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetPromoProductsUseCase {
  GetPromoProductsUseCase(this._repository);

  final ProductRepository _repository;

  Future<Either<Failure, List<Product>>> call() =>
      _repository.getPromoProducts();
}
