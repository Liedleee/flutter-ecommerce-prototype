import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dynamic_product_catalog/controllers/product_controller.dart';
import 'package:intl/intl.dart';
import '../../../models/product_model.dart';
import '../../details/details_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final formatter =
        NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    final ProductController productController = Get.find();

    return GestureDetector(
      onTap: () {
        // Navigasi ke halaman detail
        Get.to(() => DetailsScreen(product: product));
      },
      onLongPress: () {
        // Toggle selection on long press
        productController.toggleSelection(product.id);
      },
      child: Obx(() {
        final isSelected = productController.selectedIndices.contains(product.id);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: isSelected ? Colors.deepPurple.withOpacity(0.06) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: isSelected ? Colors.deepPurple.withOpacity(0.2) : Colors.grey.withOpacity(0.08),
                spreadRadius: isSelected ? 3 : 1,
                blurRadius: isSelected ? 8 : 3,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          transform: isSelected ? (Matrix4.identity()..scale(1.02)) : Matrix4.identity(),
          transformAlignment: Alignment.center,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Image.network(
                    product.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.broken_image, size: 40)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        formatter.format(product.price),
                        style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
