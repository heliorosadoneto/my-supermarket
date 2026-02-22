import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/payment_method.dart';
import '../repositories/checkout_repository.dart';

class SetPaymentMethodUseCase {
  SetPaymentMethodUseCase(this._repository);

  final CheckoutRepository _repository;

  Future<Either<Failure, void>> call(PaymentMethod method) =>
      _repository.setPaymentMethod(method);
}
