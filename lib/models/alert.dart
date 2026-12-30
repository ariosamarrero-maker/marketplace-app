class Alert {
  final String id;
  final String userId;
  final String? keyword;
  final String? categoryId;
  final double? maxPrice;
  final bool active;
  final DateTime createdAt;

  const Alert({
    required this.id,
    required this.userId,
    this.keyword,
    this.categoryId,
    this.maxPrice,
    this.active = true,
    required this.createdAt,
  });

  Alert copyWith({
    String? keyword,
    String? categoryId,
    double? maxPrice,
    bool? active,
  }) {
    return Alert(
      id: id,
      userId: userId,
      keyword: keyword ?? this.keyword,
      categoryId: categoryId ?? this.categoryId,
      maxPrice: maxPrice ?? this.maxPrice,
      active: active ?? this.active,
      createdAt: createdAt,
    );
  }
}
