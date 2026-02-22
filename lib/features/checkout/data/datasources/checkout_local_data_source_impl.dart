import '../../domain/entities/address.dart';
import '../../domain/entities/delivery_option.dart';
import '../../domain/entities/payment_method.dart';
import 'checkout_local_data_source.dart';

class CheckoutLocalDataSourceImpl implements CheckoutLocalDataSource {
  DeliveryOption? _deliveryOption;
  Address? _address;
  DateTime? _deliveryTime;
  PaymentMethod? _paymentMethod;

  @override
  List<DeliveryOption> getDeliveryOptions() => [
        const DeliveryOption(
          type: DeliveryType.pickup,
          label: 'Pegar no local',
        ),
        const DeliveryOption(
          type: DeliveryType.delivery,
          label: 'Entregar',
        ),
      ];

  @override
  List<PaymentMethod> getPaymentMethods() => [
        const PaymentMethod(type: PaymentMethodType.pix, label: 'Pix'),
        const PaymentMethod(type: PaymentMethodType.card, label: 'Cartão'),
        const PaymentMethod(
          type: PaymentMethodType.onDelivery,
          label: 'Na entrega',
        ),
      ];

  @override
  Future<void> setDeliveryOption(DeliveryOption option) async {
    _deliveryOption = option;
  }

  @override
  Future<void> setAddress(Address address) async {
    _address = address;
  }

  @override
  Future<void> setDeliveryTime(DateTime time) async {
    _deliveryTime = time;
  }

  @override
  Future<void> setPaymentMethod(PaymentMethod method) async {
    _paymentMethod = method;
  }

  @override
  DeliveryOption? getSelectedDeliveryOption() => _deliveryOption;

  @override
  Address? getSelectedAddress() => _address;

  @override
  DateTime? getSelectedDeliveryTime() => _deliveryTime;

  @override
  PaymentMethod? getSelectedPaymentMethod() => _paymentMethod;
}
