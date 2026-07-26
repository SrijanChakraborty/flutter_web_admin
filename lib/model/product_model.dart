class ProductModel {
  final String id;
  final String name;
  final String category;
  final String productType; // 🔹 Product Type Added
  final double price;
  final String imageUrl;
  bool isActive;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.productType,
    required this.price,
    required this.imageUrl,
    this.isActive = true,
  });

  // 🔹 CopyWith Method
  ProductModel copyWith({
    String? id,
    String? name,
    String? category,
    String? productType,
    double? price,
    String? imageUrl,
    bool? isActive,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      productType: productType ?? this.productType,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
    );
  }
}