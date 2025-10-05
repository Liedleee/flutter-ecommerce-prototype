import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  final products = <Product>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() {
    // Simulasi data dari API
    var productData = List.generate(
      20,
      (index) => Product(
        id: index,
        name: 'Produk Fashion ${index + 1}',
        price: (index + 1) * 75000.50,
        imageUrl: 'https://picsum.photos/seed/${index + 1}/400',
        description:
            'Ini adalah deskripsi detail untuk Produk Fashion ${index + 1}. Terbuat dari bahan berkualitas tinggi yang nyaman dipakai sehari-hari, dengan desain modern yang akan meningkatkan penampilan Anda.',
      ),
    );
    products.assignAll(productData);
  }
}
