import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this._dataSource);

  final ProductLocalDataSource _dataSource;

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    try {
      final models = _dataSource.getProducts();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (_) {
      return Left(const CacheFailure(message: 'Erro ao carregar produtos'));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> searchProducts(String query) async {
    try {
      final models = _dataSource.searchProducts(query);
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (_) {
      return Left(const CacheFailure(message: 'Erro na busca'));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getPromoProducts() async {
    try {
      final models = _dataSource.getPromoProducts();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (_) {
      return Left(const CacheFailure(message: 'Erro ao carregar promoções'));
    }
  }
}
