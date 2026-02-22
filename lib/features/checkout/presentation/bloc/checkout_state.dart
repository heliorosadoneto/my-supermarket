import 'package:equatable/equatable.dart';

import '../../domain/entities/address.dart';
import '../../domain/entities/delivery_option.dart';
import '../../domain/entities/payment_method.dart';

enum CheckoutStep { deliveryOption, address, deliveryTime, payment, summary }

abstract class CheckoutState extends Equatable {
  const CheckoutState();

  @override
  List<Object?> get props => [];
}

class CheckoutInitial extends CheckoutState {
  const CheckoutInitial();
}

class CheckoutLoading extends CheckoutState {
  const CheckoutLoading();
}

class CheckoutDeliveryOptions extends CheckoutState {
  const CheckoutDeliveryOptions(this.options);

  final List<DeliveryOption> options;

  @override
  List<Object?> get props => [options];
}

class CheckoutPaymentMethods extends CheckoutState {
  const CheckoutPaymentMethods(this.methods);

  final List<PaymentMethod> methods;

  @override
  List<Object?> get props => [methods];
}

class CheckoutAddressForm extends CheckoutState {
  const CheckoutAddressForm();
}

class CheckoutDeliveryTimeForm extends CheckoutState {
  const CheckoutDeliveryTimeForm();
}

class CheckoutSummary extends CheckoutState {
  const CheckoutSummary({
    required this.deliveryOption,
    this.address,
    this.deliveryTime,
    required this.paymentMethod,
  });

  final DeliveryOption deliveryOption;
  final Address? address;
  final DateTime? deliveryTime;
  final PaymentMethod paymentMethod;

  @override
  List<Object?> get props => [deliveryOption, address, deliveryTime, paymentMethod];
}

class CheckoutError extends CheckoutState {
  const CheckoutError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
