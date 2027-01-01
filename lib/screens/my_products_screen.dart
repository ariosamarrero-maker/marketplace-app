import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/product.dart';
import '../services/supabase_service.dart';
import 'publish_product_screen.dart';

class MyProductsScreen extends StatefulWidget {
  const MyProductsScreen({super.key});

  @override
  State<MyProductsScreen> createState() => _MyProductsScreenState();
}

class _MyProductsScreenState extends State<MyProductsScreen> {
  List<Product> _products = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final userId = SupabaseService.currentUserId;
    if (userId == null) {
      setState(() => _isLoading = false);
      return;
    }
    try {
      final rows = await SupabaseService.getMyProducts(userId);
      final products = rows.map(_mapProduct).toList();
      if (mounted) setState(() { _products = products; _isLoading = false; });
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Product _mapProduct(Map<String, dynamic> row) {
    final statusStr = row['status'] as String? ?? 'available';
    final status = statusStr == 'sold'
        ? ProductStatus.vendido
        : statusStr == 'draft'
            ? ProductStatus.pausado
            : ProductStatus.activo;
    final photos = <String>[];
    if (row['image_url'] != null) photos.add(row['image_url'] as String);
    return Product(
      id: row['id'] as String,
      businessId: row['business_id'] as String? ?? '',
      categoryId: row['category_id'] as String? ?? '',
      title: row['title'] as String,
      description: row['description'] as String? ?? '',
      price: (row['price'] as num).toDouble(),
      condition: row['condition'] == 'usado'
          ? ProductCondition.usado
          : ProductCondition.nuevo,
      stock: row['stock'] as int? ?? 0,
      photos: photos,
      status: status,
      createdAt: DateTime.parse(row['created_at'] as String),
      updatedAt: DateTime.parse(row['updated_at'] as String),
    );
  }

  Future<void> _markSold(String productId) async {
    await SupabaseService.updateProductStatus(productId, 'sold');
    await _loadProducts();
  }

  Future<void> _deleteProduct(String productId) async {
    await SupabaseService.deleteProduct(productId);
    await _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.base,
      appBar: AppBar(
        title: const Text('Mis productos'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _products.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 80,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'No tienes productos publicados',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const PublishProductScreen(),
                            ),
                          ).then((_) => _loadProducts());
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('Publicar producto'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _products.length,
                  itemBuilder: (context, index) {
                    final product = _products[index];
                    return Card(
                      child: ListTile(
                        leading: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.border,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.image, color: AppColors.textSecondary),
                        ),
                        title: Text(
                          product.title,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        subtitle: Text(
                          '\$${product.price.toStringAsFixed(2)} · ${product.status.name}',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            color: AppColors.textSecondary,
                          ),
                        ),
                        trailing: PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'sold') _markSold(product.id);
                            if (value == 'delete') _deleteProduct(product.id);
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Text('Editar'),
                            ),
                            const PopupMenuItem(
                              value: 'sold',
                              child: Text('Marcar como vendido'),
                            ),
                            const PopupMenuItem(
                              value: 'pause',
                              child: Text('Pausar'),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text('Eliminar'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}