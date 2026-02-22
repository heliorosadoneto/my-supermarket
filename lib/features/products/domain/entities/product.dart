import 'package:equatable/equatable.dart';

class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.unit = 'un',
    this.description,
  });

  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final String unit;
  final String? description;

  @override
  List<Object?> get props => [id, name, imageUrl, price, unit, description];
}
