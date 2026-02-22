import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/address.dart';
import '../entities/delivery_option.dart';
import '../entities/payment_method.dart';

abstract class CheckoutRepository {
  Future<Either<Failure, List<DeliveryOption>>> getDeliveryOptions();
  Future<Either<Failure, List<PaymentMethod>>> getPaymentMethods();
  Future<Either<Failure, void>> setDeliveryOption(DeliveryOption option);
  Future<Either<Failure, void>> setAddress(Address address);
  Future<Either<Failure, void>> setDeliveryTime(DateTime time);
  Future<Either<Failure, void>> setPaymentMethod(PaymentMethod method);
}
