import 'package:equatable/equatable.dart';

enum DeliveryType { pickup, delivery }

class DeliveryOption extends Equatable {
  const DeliveryOption({
    required this.type,
    required this.label,
  });

  final DeliveryType type;
  final String label;

  bool get isPickup => type == DeliveryType.pickup;
  bool get isDelivery => type == DeliveryType.delivery;

  @override
  List<Object?> get props => [type, label];
}
