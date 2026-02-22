import '../../domain/entities/address.dart';
import '../../domain/entities/delivery_option.dart';
import '../../domain/entities/payment_method.dart';

abstract class CheckoutLocalDataSource {
  List<DeliveryOption> getDeliveryOptions();
  List<PaymentMethod> getPaymentMethods();
  Future<void> setDeliveryOption(DeliveryOption option);
  Future<void> setAddress(Address address);
  Future<void> setDeliveryTime(DateTime time);
  Future<void> setPaymentMethod(PaymentMethod method);
  DeliveryOption? getSelectedDeliveryOption();
  Address? getSelectedAddress();
  DateTime? getSelectedDeliveryTime();
  PaymentMethod? getSelectedPaymentMethod();
}
