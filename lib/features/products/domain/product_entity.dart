class ProductEntity {
  final String id;
  final String name;
  final double price;
  final String? imageUrl;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
  });
}
