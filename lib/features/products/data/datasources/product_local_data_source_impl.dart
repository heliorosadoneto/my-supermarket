import '../models/product_model.dart';
import 'product_local_data_source.dart';

/// Mock: produtos com imagens da internet para demonstração.
class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  @override
  List<ProductModel> getProducts() => _mockProducts;

  @override
  List<ProductModel> searchProducts(String query) {
    if (query.trim().isEmpty) return _mockProducts;
    final q = query.toLowerCase();
    return _mockProducts
        .where((p) => p.name.toLowerCase().contains(q))
        .toList();
  }

  @override
  List<ProductModel> getPromoProducts() => _mockProducts.take(4).toList();

  /// Placeholders com nome do produto (placehold.co). Cor verde do app.
  static const String _imgBase =
      'https://placehold.co/400x300/C8E6C9/1B5E20?text=';

  static final List<ProductModel> _mockProducts = [
    ProductModel(
      id: '1',
      name: 'Tomate',
      imageUrl: '${_imgBase}Tomate',
      price: 4.99,
      unit: 'kg',
      description:
          'Tomate fresco e maduro, ideal para saladas e molhos. Produto selecionado.',
    ),
    ProductModel(
      id: '2',
      name: 'Leite Integral',
      imageUrl: '${_imgBase}Leite',
      price: 5.49,
      unit: 'L',
      description:
          'Leite integral 1L, rico em cálcio e vitaminas. Validade estendida.',
    ),
    ProductModel(
      id: '3',
      name: 'Pão de Forma',
      imageUrl: '${_imgBase}P%C3%A3o',
      price: 8.99,
      unit: 'un',
      description:
          'Pão de forma fofinho, fatias grossas. Perfeito para café da manhã.',
    ),
    ProductModel(
      id: '4',
      name: 'Arroz Branco',
      imageUrl: '${_imgBase}Arroz',
      price: 22.90,
      unit: 'kg',
      description:
          'Arroz branco tipo 1, grãos soltinhos. Embalagem 5kg.',
    ),
    ProductModel(
      id: '5',
      name: 'Feijão Preto',
      imageUrl: '${_imgBase}Feij%C3%A3o',
      price: 7.99,
      unit: 'kg',
    ),
    ProductModel(
      id: '6',
      name: 'Banana',
      imageUrl: '${_imgBase}Banana',
      price: 6.99,
      unit: 'kg',
    ),
    ProductModel(
      id: '7',
      name: 'Ovos',
      imageUrl: '${_imgBase}Ovos',
      price: 15.90,
      unit: 'dz',
    ),
    ProductModel(
      id: '8',
      name: 'Queijo Mussarela',
      imageUrl: '${_imgBase}Queijo',
      price: 34.90,
      unit: 'kg',
    ),
    ProductModel(
      id: '9',
      name: 'Iogurte Natural',
      imageUrl: '${_imgBase}Iogurte',
      price: 3.99,
      unit: 'un',
    ),
    ProductModel(
      id: '10',
      name: 'Azeite de Oliva',
      imageUrl: '${_imgBase}Azeite',
      price: 29.90,
      unit: 'L',
    ),
  ];
}
