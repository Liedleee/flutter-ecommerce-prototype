import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dynamic_product_catalog/models/cart_item_model.dart';
import 'package:dynamic_product_catalog/models/product_model.dart';

class CartController extends GetxController {
  final cartItems = <CartItem>[].obs;

  // Properti 'computed' untuk total harga
  double get totalPrice => cartItems.fold(0, (sum, item) {
        return sum + (item.product.price * item.quantity.value);
      });
      
  // Properti 'computed' untuk total jumlah item (untuk badge)
  int get totalItems => cartItems.fold(0, (sum, item) {
        return sum + item.quantity.value;
      });

  void addToCart(Product product) {
    // Cek apakah produk sudah ada di keranjang
    final index = cartItems.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      // Jika sudah ada, tambah jumlahnya
      cartItems[index].quantity.value++;
    } else {
      // Jika belum ada, tambahkan sebagai item baru
      cartItems.add(CartItem(product: product));
    }

    // Tampilkan notifikasi
    Get.snackbar(
      'Berhasil Ditambahkan',
      '${product.name} ditambahkan ke keranjang.',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
      margin: const EdgeInsets.all(12),
      backgroundColor: Colors.green.withOpacity(0.8),
      colorText: Colors.white,
    );
  }

  void removeFromCart(CartItem cartItem) {
    cartItems.remove(cartItem);
  }
  
  void incrementQuantity(CartItem cartItem) {
    cartItem.quantity.value++;
  }

  void decrementQuantity(CartItem cartItem) {
    if (cartItem.quantity.value > 1) {
      cartItem.quantity.value--;
    } else {
      // Jika jumlahnya 1, hapus dari keranjang
      removeFromCart(cartItem);
    }
  }
}
