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

  factory Product.fromMap(Map<String, dynamic> map) {
    final statusStr = map['status'] as String? ?? 'available';
    final status = statusStr == 'sold'
        ? ProductStatus.vendido
        : statusStr == 'draft'
            ? ProductStatus.pausado
            : ProductStatus.activo;
    final photos = <String>[];
    if (map['image_url'] != null) photos.add(map['image_url'] as String);
    return Product(
      id: map['id'] as String,
      businessId: map['business_id'] as String? ?? '',
      categoryId: map['category_id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0,
      condition: map['condition'] == 'usado'
          ? ProductCondition.usado
          : ProductCondition.nuevo,
      stock: map['stock'] as int? ?? 0,
      photos: photos,
      status: status,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : DateTime.now(),
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : DateTime.now(),
    );
  }
}
