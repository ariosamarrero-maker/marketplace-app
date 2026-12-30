import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/alert.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  final List<Alert> _alerts = [];

  void _createAlert() {
    showDialog(
      context: context,
      builder: (context) => _CreateAlertDialog(
        onCreate: (alert) {
          setState(() => _alerts.add(alert));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.base,
      appBar: AppBar(
        title: const Text('Mis alertas'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: _alerts.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_none,
                    size: 80,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No tienes alertas creadas',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _createAlert,
                    icon: const Icon(Icons.add),
                    label: const Text('Crear alerta'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _alerts.length,
              itemBuilder: (context, index) {
                final alert = _alerts[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.notifications,
                      color: AppColors.accent,
                    ),
                    title: Text(
                      alert.keyword ?? 'Alerta por categoría',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    subtitle: Text(
                      alert.active ? 'Activa' : 'Pausada',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: alert.active
                            ? AppColors.success
                            : AppColors.textSecondary,
                      ),
                    ),
                    trailing: Switch(
                      value: alert.active,
                      onChanged: (value) {
                        setState(() {
                          _alerts[index] = alert.copyWith(active: value);
                        });
                      },
                      activeColor: AppColors.accent,
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: _alerts.isNotEmpty
          ? FloatingActionButton(
              onPressed: _createAlert,
              backgroundColor: AppColors.accent,
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }
}

class _CreateAlertDialog extends StatefulWidget {
  final Function(Alert) onCreate;

  const _CreateAlertDialog({required this.onCreate});

  @override
  State<_CreateAlertDialog> createState() => _CreateAlertDialogState();
}

class _CreateAlertDialogState extends State<_CreateAlertDialog> {
  final _keywordController = TextEditingController();
  double? _maxPrice;

  @override
  void dispose() {
    _keywordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Crear alerta'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _keywordController,
            decoration: const InputDecoration(
              labelText: 'Palabra clave',
              hintText: 'Ej: zapatillas running',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Precio máximo (opcional)',
            ),
            onChanged: (value) {
              _maxPrice = double.tryParse(value);
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            final alert = Alert(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              userId: 'current_user',
              keyword: _keywordController.text,
              maxPrice: _maxPrice,
              createdAt: DateTime.now(),
            );
            widget.onCreate(alert);
            Navigator.of(context).pop();
          },
          child: const Text('Crear'),
        ),
      ],
    );
  }
}
