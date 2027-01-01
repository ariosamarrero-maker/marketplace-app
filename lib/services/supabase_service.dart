import 'package:supabase_flutter/supabase_flutter.dart';

/// Singleton que centraliza el cliente de Supabase.
class SupabaseService {
  SupabaseService._();

  static final SupabaseClient client = Supabase.instance.client;

  /// Inicializa el cliente con la URL y la anon key del proyecto.
  /// Reemplazá los valores por los de tu dashboard de Supabase
  /// (Settings → API).
  static Future<void> init() async {
    await Supabase.initialize(
      url: 'https://bmzwfrqdmwmbfmddcpiu.supabase.co',
      anonKey: 'sb_publishable_pFy2JxZdrAiqGePryO9jlg_TzmG9Bal',
    );
  }

  // =========================================================================
  // Categorías
  // =========================================================================
  static Future<List<Map<String, dynamic>>> getCategories() async {
    final response = await client
        .from('categories')
        .select('id, name, slug')
        .order('name');
    return List<Map<String, dynamic>>.from(response);
  }

  // =========================================================================
  // Productos
  // =========================================================================
  static Future<List<Map<String, dynamic>>> getProducts({
    String? categoryId,
    String? keyword,
    double? maxPrice,
    String? condition,
  }) async {
    var query = client
        .from('products')
        .select('*, categories(name)')
        .eq('status', 'available');

    if (categoryId != null && categoryId.isNotEmpty) {
      query = query.eq('category_id', categoryId);
    }
    if (keyword != null && keyword.isNotEmpty) {
      query = query.ilike('title', '%$keyword%');
    }
    if (maxPrice != null) {
      query = query.lte('price', maxPrice);
    }
    if (condition != null && condition.isNotEmpty) {
      query = query.eq('condition', condition);
    }

    final response = await query.order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  static Future<List<Map<String, dynamic>>> getMyProducts(String ownerId) async {
    final response = await client
        .from('products')
        .select('*, categories(name)')
        .eq('owner_id', ownerId)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  static Future<Map<String, dynamic>?> createProduct({
    required String ownerId,
    required String businessId,
    required String categoryId,
    required String title,
    required String description,
    required double price,
    required String condition,
    required int stock,
    String? imageUrl,
  }) async {
    final response = await client.from('products').insert({
      'owner_id': ownerId,
      'business_id': businessId,
      'category_id': categoryId,
      'title': title,
      'description': description,
      'price': price,
      'condition': condition,
      'stock': stock,
      'image_url': imageUrl,
      'status': 'available',
    }).select().single();
    return response;
  }

  static Future<void> updateProductStatus(String productId, String status) async {
    await client
        .from('products')
        .update({'status': status, 'updated_at': DateTime.now().toIso8601String()})
        .eq('id', productId);
  }

  static Future<void> deleteProduct(String productId) async {
    await client.from('products').delete().eq('id', productId);
  }

  // =========================================================================
  // Favoritos
  // =========================================================================
  static Future<List<Map<String, dynamic>>> getFavorites(String userId) async {
    final response = await client
        .from('favorites')
        .select('''
          id,
          product_id,
          products (
            id, title, price, condition, stock, status, image_url,
            categories(name)
          )
        ''')
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  static Future<void> addFavorite(String userId, String productId) async {
    await client.from('favorites').insert({
      'user_id': userId,
      'product_id': productId,
    });
  }

  static Future<void> removeFavorite(String userId, String productId) async {
    await client
        .from('favorites')
        .delete()
        .eq('user_id', userId)
        .eq('product_id', productId);
  }

  static Future<bool> isFavorite(String userId, String productId) async {
    final response = await client
        .from('favorites')
        .select('id')
        .eq('user_id', userId)
        .eq('product_id', productId)
        .maybeSingle();
    return response != null;
  }

  // =========================================================================
  // Alertas
  // =========================================================================
  static Future<List<Map<String, dynamic>>> getAlerts(String userId) async {
    final response = await client
        .from('alerts')
        .select('*, categories(name)')
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  static Future<Map<String, dynamic>?> createAlert({
    required String userId,
    String? keyword,
    String? categoryId,
    double? maxPrice,
  }) async {
    final response = await client.from('alerts').insert({
      'user_id': userId,
      'keyword': keyword,
      'category_id': categoryId,
      'max_price': maxPrice,
      'active': true,
    }).select().single();
    return response;
  }

  static Future<void> toggleAlert(String alertId, bool active) async {
    await client.from('alerts').update({'active': active}).eq('id', alertId);
  }

  static Future<void> deleteAlert(String alertId) async {
    await client.from('alerts').delete().eq('id', alertId);
  }

  // =========================================================================
  // Perfil y negocio
  // =========================================================================
  static Future<Map<String, dynamic>?> getProfile(String userId) async {
    final response = await client
        .from('profiles')
        .select('*')
        .eq('id', userId)
        .maybeSingle();
    return response;
  }

  static Future<Map<String, dynamic>?> getBusinessByOwner(String ownerId) async {
    final response = await client
        .from('businesses')
        .select('*')
        .eq('owner_id', ownerId)
        .maybeSingle();
    return response;
  }

  static Future<Map<String, dynamic>?> createBusiness({
    required String ownerId,
    required String name,
    String? description,
    String? address,
    String? phone,
  }) async {
    final response = await client.from('businesses').insert({
      'owner_id': ownerId,
      'name': name,
      'description': description,
      'address': address,
      'phone': phone,
    }).select().single();
    return response;
  }

  // =========================================================================
  // Conversaciones y mensajes (chat)
  // =========================================================================
  static Future<List<Map<String, dynamic>>> getConversations(String userId) async {
    final response = await client
        .from('conversations')
        .select('''
          id,
          buyer_id,
          seller_id,
          product_id,
          created_at,
          products (id, title, image_url),
          profiles!conversations_buyer_id_fkey (id, full_name),
          profiles!conversations_seller_id_fkey (id, full_name)
        ''')
        .or('buyer_id.eq.$userId,seller_id.eq.$userId')
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  static Future<Map<String, dynamic>?> getOrCreateConversation({
    required String buyerId,
    required String sellerId,
    String? productId,
  }) async {
    // Buscar conversación existente
    final existing = await client
        .from('conversations')
        .select('*')
        .eq('buyer_id', buyerId)
        .eq('seller_id', sellerId)
        .maybeSingle();

    if (existing != null) return existing;

    // Crear nueva
    final response = await client.from('conversations').insert({
      'buyer_id': buyerId,
      'seller_id': sellerId,
      'product_id': productId,
    }).select().single();
    return response;
  }

  static Future<List<Map<String, dynamic>>> getMessages(String conversationId) async {
    final response = await client
        .from('messages')
        .select('*, profiles(full_name)')
        .eq('conversation_id', conversationId)
        .order('created_at', ascending: true);
    return List<Map<String, dynamic>>.from(response);
  }

  static Future<Map<String, dynamic>?> sendMessage({
    required String conversationId,
    required String senderId,
    required String content,
  }) async {
    final response = await client.from('messages').insert({
      'conversation_id': conversationId,
      'sender_id': senderId,
      'content': content,
    }).select().single();
    return response;
  }

  // =========================================================================
  // Realtime: suscribirse a mensajes de una conversación
  // =========================================================================
  static RealtimeChannel subscribeToMessages(
    String conversationId,
    void Function(Map<String, dynamic> payload) onMessage,
  ) {
    return client
        .channel('messages:$conversationId')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'messages',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'conversation_id',
            value: conversationId,
          ),
          callback: (payload) => onMessage(payload.newRecord),
        )
        .subscribe();
  }

  static Future<void> updateProfile({
    required String userId,
    String? fullName,
    String? phone,
    bool? notificationsEnabled,
  }) async {
    final updates = <String, dynamic>{};
    if (fullName != null) updates['full_name'] = fullName;
    if (phone != null) updates['phone'] = phone;
    if (notificationsEnabled != null) {
      updates['notifications_enabled'] = notificationsEnabled;
    }
    if (updates.isEmpty) return;
    await client.from('profiles').update(updates).eq('id', userId);
  }

  // =========================================================================
  // Auth helpers
  // =========================================================================
  static String? get currentUserId => client.auth.currentUser?.id;
  static String? get currentUserEmail => client.auth.currentUser?.email;

  static Future<void> updatePassword(String newPassword) async {
    await client.auth.updateUser(UserAttributes(password: newPassword));
  }
}
