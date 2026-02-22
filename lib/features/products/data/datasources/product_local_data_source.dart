import '../models/product_model.dart';

abstract class ProductLocalDataSource {
  List<ProductModel> getProducts();
  List<ProductModel> searchProducts(String query);
  List<ProductModel> getPromoProducts();
}
