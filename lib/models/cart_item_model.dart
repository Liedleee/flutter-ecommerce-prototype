import 'package:get/get.dart';
import 'package:dynamic_product_catalog/models/product_model.dart';

class CartItem {
  final Product product;
  final RxInt quantity; // <-- Gunakan RxInt agar reaktif

  CartItem({required this.product, int quantity = 1})
      : quantity = quantity.obs;
}
