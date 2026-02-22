import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../../products/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_data_source.dart';

class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl(this._dataSource);

  final CartLocalDataSource _dataSource;

  @override
  Future<Either<Failure, List<CartItem>>> getCart() async {
    try {
      return Right(_dataSource.getCart());
    } catch (_) {
      return Left(const CacheFailure(message: 'Erro ao carregar carrinho'));
    }
  }

  @override
  Future<Either<Failure, void>> addToCart(Product product,
      {int quantity = 1}) async {
    try {
      await _dataSource.addToCart(product, quantity: quantity);
      return const Right(null);
    } catch (_) {
      return Left(const CacheFailure(message: 'Erro ao adicionar'));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromCart(String productId) async {
    try {
      await _dataSource.removeFromCart(productId);
      return const Right(null);
    } catch (_) {
      return Left(const CacheFailure(message: 'Erro ao remover'));
    }
  }

  @override
  Future<Either<Failure, void>> updateQuantity(
      String productId, int quantity) async {
    try {
      await _dataSource.updateQuantity(productId, quantity);
      return const Right(null);
    } catch (_) {
      return Left(const CacheFailure(message: 'Erro ao atualizar'));
    }
  }

  @override
  Future<Either<Failure, int>> getTotalItemsCount() async {
    try {
      return Right(_dataSource.getTotalItemsCount());
    } catch (_) {
      return Left(const CacheFailure());
    }
  }

  @override
  Stream<List<CartItem>> watchCart() => _dataSource.watchCart();
}
