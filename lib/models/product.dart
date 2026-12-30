enum ProductCondition { nuevo, usado }

enum ProductStatus { activo, vendido, pausado }

class Product {
  final String id;
  final String businessId;
  final String categoryId;
  final String title;
  final String description;
  final double price;
  final ProductCondition condition;
  final int stock;
  final List<String> photos;
  final ProductStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Product({
    required this.id,
    required this.businessId,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.price,
    required this.condition,
    required this.stock,
    required this.photos,
    this.status = ProductStatus.activo,
    required this.createdAt,
    required this.updatedAt,
  });

  Product copyWith({
    String? title,
    String? description,
    double? price,
    ProductCondition? condition,
    int? stock,
    List<String>? photos,
    ProductStatus? status,
  }) {
    return Product(
      id: id,
      businessId: businessId,
      categoryId: categoryId,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      condition: condition ?? this.condition,
      stock: stock ?? this.stock,
      photos: photos ?? this.photos,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
