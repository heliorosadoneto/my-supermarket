import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/checkout_repository.dart';

class SetDeliveryTimeUseCase {
  SetDeliveryTimeUseCase(this._repository);

  final CheckoutRepository _repository;

  Future<Either<Failure, void>> call(DateTime time) =>
      _repository.setDeliveryTime(time);
}
