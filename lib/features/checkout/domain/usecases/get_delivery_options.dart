import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/delivery_option.dart';
import '../repositories/checkout_repository.dart';

class GetDeliveryOptionsUseCase {
  GetDeliveryOptionsUseCase(this._repository);

  final CheckoutRepository _repository;

  Future<Either<Failure, List<DeliveryOption>>> call() =>
      _repository.getDeliveryOptions();
}
