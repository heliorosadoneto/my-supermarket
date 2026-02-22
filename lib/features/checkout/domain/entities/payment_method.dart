import 'package:equatable/equatable.dart';

enum PaymentMethodType { pix, card, onDelivery }

class PaymentMethod extends Equatable {
  const PaymentMethod({
    required this.type,
    required this.label,
  });

  final PaymentMethodType type;
  final String label;

  @override
  List<Object?> get props => [type, label];
}
