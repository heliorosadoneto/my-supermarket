import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/delivery_option.dart';
import '../repositories/checkout_repository.dart';

class SetDeliveryOptionUseCase {
  SetDeliveryOptionUseCase(this._repository);

  final CheckoutRepository _repository;

  Future<Either<Failure, void>> call(DeliveryOption option) =>
      _repository.setDeliveryOption(option);
}
