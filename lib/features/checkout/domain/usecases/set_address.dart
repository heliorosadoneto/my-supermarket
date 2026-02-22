import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/address.dart';
import '../repositories/checkout_repository.dart';

class SetAddressUseCase {
  SetAddressUseCase(this._repository);

  final CheckoutRepository _repository;

  Future<Either<Failure, void>> call(Address address) =>
      _repository.setAddress(address);
}
