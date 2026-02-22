import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/address.dart';
import '../../domain/entities/delivery_option.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/repositories/checkout_repository.dart';
import '../datasources/checkout_local_data_source.dart';

class CheckoutRepositoryImpl implements CheckoutRepository {
  CheckoutRepositoryImpl(this._dataSource);

  final CheckoutLocalDataSource _dataSource;

  @override
  Future<Either<Failure, List<DeliveryOption>>> getDeliveryOptions() async {
    try {
      return Right(_dataSource.getDeliveryOptions());
    } catch (_) {
      return Left(const CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<PaymentMethod>>> getPaymentMethods() async {
    try {
      return Right(_dataSource.getPaymentMethods());
    } catch (_) {
      return Left(const CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> setDeliveryOption(DeliveryOption option) async {
    try {
      await _dataSource.setDeliveryOption(option);
      return const Right(null);
    } catch (_) {
      return Left(const CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> setAddress(Address address) async {
    try {
      await _dataSource.setAddress(address);
      return const Right(null);
    } catch (_) {
      return Left(const CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> setDeliveryTime(DateTime time) async {
    try {
      await _dataSource.setDeliveryTime(time);
      return const Right(null);
    } catch (_) {
      return Left(const CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> setPaymentMethod(PaymentMethod method) async {
    try {
      await _dataSource.setPaymentMethod(method);
      return const Right(null);
    } catch (_) {
      return Left(const CacheFailure());
    }
  }
}
