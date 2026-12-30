class Conversation {
  final String id;
  final String clientId;
  final String businessId;
  final String? productId;
  final DateTime createdAt;
  final DateTime lastActivity;

  const Conversation({
    required this.id,
    required this.clientId,
    required this.businessId,
    this.productId,
    required this.createdAt,
    required this.lastActivity,
  });
}
