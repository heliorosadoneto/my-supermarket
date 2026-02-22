import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.price,
    super.unit,
    super.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      price: (json['price'] as num).toDouble(),
      unit: json['unit'] as String? ?? 'un',
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'imageUrl': imageUrl,
        'price': price,
        'unit': unit,
        'description': description,
      };

  Product toEntity() => Product(
        id: id,
        name: name,
        imageUrl: imageUrl,
        price: price,
        unit: unit,
        description: description,
      );
}
