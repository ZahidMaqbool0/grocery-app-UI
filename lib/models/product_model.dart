class ProductModel {
  final int id;
  final String name;
  final String description;
  final String imagePath;

  final double price;
  final double? discountPrice;

  final int categoryId;
  final bool isAvailable;
  final int stockQuantity;

  final double rating;
  final int reviewCount;

  final bool isFeatured;
  final bool isFavorite;

  final String unit;
  final String weight;

  int cartQuantity;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.discountPrice,
    required this.categoryId,
    required this.isAvailable,
    required this.stockQuantity,
    required this.rating,
    required this.reviewCount,
    required this.isFeatured,
    required this.isFavorite,
    required this.unit,
    required this.weight,
    this.cartQuantity = 1,
  });
}
