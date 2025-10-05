import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
	final products = <Product>[].obs;

	final selectedIndices = <int>{}.obs;

	@override
	void onInit() {
		super.onInit();
		fetchProducts();
	}

	void fetchProducts() {
		var productData = List.generate(
			20,
			(index) => Product(
				id: index,
				name: 'Produk ${index + 1}',
				price: (index + 1) * 15000.0,
				imageUrl: 'https://picsum.photos/seed/${index + 1}/400',
				description: 'Deskripsi produk ${index + 1}',
			),
		);
		products.assignAll(productData);
	}

	void toggleSelection(int index) {
		if (selectedIndices.contains(index)) {
			selectedIndices.remove(index);
		} else {
			selectedIndices.add(index);
		}
	}

}

