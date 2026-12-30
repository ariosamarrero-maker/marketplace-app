import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/category.dart';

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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    // TODO: aplicar filtros y buscar productos
    Navigator.of(context).pop();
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Campo de búsqueda
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Buscar productos',
                hintText: 'Ej: zapatillas, celular, mesa',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 24),
            // Filtros
            const Text(
              'Filtros',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            // Categoría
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
            const SizedBox(height: 16),
            // Precio máximo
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
            const SizedBox(height: 16),
            // Condición
            const Text(
              'Condición',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: const Text('Nuevo'),
                    selected: _condition == 'nuevo',
                    onSelected: (_) {
                      setState(() => _condition = 'nuevo');
                    },
                    selectedColor: AppColors.accent,
                    labelStyle: TextStyle(
                      color: _condition == 'nuevo'
                          ? Colors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ChoiceChip(
                    label: const Text('Usado'),
                    selected: _condition == 'usado',
                    onSelected: (_) {
                      setState(() => _condition = 'usado');
                    },
                    selectedColor: AppColors.accent,
                    labelStyle: TextStyle(
                      color: _condition == 'usado'
                          ? Colors.white
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: _applyFilters,
                child: const Text('Buscar'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
