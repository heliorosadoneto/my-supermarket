import 'package:equatable/equatable.dart';

class Address extends Equatable {
  const Address({
    required this.street,
    required this.number,
    required this.neighborhood,
    required this.city,
    required this.cep,
    this.complement,
  });

  final String street;
  final String number;
  final String neighborhood;
  final String city;
  final String cep;
  final String? complement;

  String get fullAddress =>
      '$street, $number${complement != null ? ' - $complement' : ''} - $neighborhood, $city - $cep';

  @override
  List<Object?> get props => [street, number, neighborhood, city, cep, complement];
}
