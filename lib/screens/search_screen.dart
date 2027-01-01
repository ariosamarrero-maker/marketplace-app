import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../services/supabase_service.dart';
import 'product_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  String? _selectedCategoryId;
  double? _maxPrice;
  String? _condition;
  List<Map<String, dynamic>> _results = [];
  bool _isLoading = false;
  bool _hasSearched = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _applyFilters() async {
    setState(() => _isLoading = true);
    try {
      final rows = await SupabaseService.getProducts(
        categoryId: _selectedCategoryId,
        keyword: _searchController.text.trim(),
        maxPrice: _maxPrice,
        condition: _condition,
      );
      if (mounted) setState(() { _results = rows; _hasSearched = true; _isLoading = false; });
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.base,
      appBar: AppBar(
        title: const Text('Buscar'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    labelText: 'Buscar productos',
                    hintText: 'Ej: zapatillas, celular, mesa',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _selectedCategoryId,
                  decoration: const InputDecoration(
                    labelText: 'Categoría',
                    prefixIcon: Icon(Icons.category),
                  ),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('Todas')),
                    ...Category.defaults.map((cat) {
                      return DropdownMenuItem(
                        value: cat.id,
                        child: Text(cat.name),
                      );
                    }),
                  ],
                  onChanged: (value) {
                    setState(() => _selectedCategoryId = value);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Precio máximo',
                    prefixIcon: Icon(Icons.attach_money),
                  ),
                  onChanged: (value) {
                    setState(() => _maxPrice = double.tryParse(value));
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Text('Nuevo'),
                        selected: _condition == 'nuevo',
                        onSelected: (_) {
                          setState(() => _condition = _condition == 'nuevo' ? null : 'nuevo');
                        },
                        selectedColor: AppColors.accent,
                        labelStyle: TextStyle(
                          color: _condition == 'nuevo' ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ChoiceChip(
                        label: const Text('Usado'),
                        selected: _condition == 'usado',
                        onSelected: (_) {
                          setState(() => _condition = _condition == 'usado' ? null : 'usado');
                        },
                        selectedColor: AppColors.accent,
                        labelStyle: TextStyle(
                          color: _condition == 'usado' ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _applyFilters,
                    child: _isLoading
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Text('Buscar'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : !_hasSearched
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search, size: 64, color: AppColors.textSecondary),
                            const SizedBox(height: 16),
                            const Text('Busca productos', style: TextStyle(fontFamily: 'Inter', fontSize: 16, color: AppColors.textSecondary)),
                          ],
                        ),
                      )
                    : _results.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.search_off, size: 64, color: AppColors.textSecondary),
                                const SizedBox(height: 16),
                                const Text('No se encontraron productos', style: TextStyle(fontFamily: 'Inter', fontSize: 16, color: AppColors.textSecondary)),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: _results.length,
                            itemBuilder: (context, index) {
                              final row = _results[index];
                              final title = row['title'] as String? ?? '';
                              final price = (row['price'] as num?)?.toDouble() ?? 0;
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
                                  title: Text(title, style: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                                  subtitle: Text('\$${price.toStringAsFixed(2)}', style: const TextStyle(fontFamily: 'Inter', color: AppColors.accent)),
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => ProductDetailScreen(
                                          product: Product.fromMap(row),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}