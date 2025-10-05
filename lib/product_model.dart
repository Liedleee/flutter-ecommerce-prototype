class Product {
  final int id;
  final String name;
  final double price; // <-- Diubah menjadi double
  final String imageUrl;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
  });
}
