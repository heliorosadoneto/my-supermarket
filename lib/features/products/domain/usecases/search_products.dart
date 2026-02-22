import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class SearchProductsUseCase {
  SearchProductsUseCase(this._repository);

  final ProductRepository _repository;

  Future<Either<Failure, List<Product>>> call(String query) =>
      _repository.searchProducts(query);
}
