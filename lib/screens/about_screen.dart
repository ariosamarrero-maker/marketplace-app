import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.base,
      appBar: AppBar(
        title: const Text('Acerca de'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.storefront,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Marketplace',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Versión 1.0.0',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Conectamos dueños de negocios con clientes: publicá tus productos '
            'una sola vez y llegá a más personas, mientras tus clientes buscan, '
            'guardan favoritos y crean alertas para no perderse nada.',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.privacy_tip_outlined, color: AppColors.textSecondary),
              title: const Text('Política de privacidad'),
              trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
              onTap: () => _showTextDialog(
                context,
                'Política de privacidad',
                'Usamos tus datos únicamente para operar el marketplace: mostrar tus '
                    'publicaciones, gestionar tus alertas y favoritos, y permitir el '
                    'chat entre compradores y vendedores. No compartimos tu '
                    'información con terceros con fines publicitarios.',
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.description_outlined, color: AppColors.textSecondary),
              title: const Text('Términos de uso'),
              trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
              onTap: () => _showTextDialog(
                context,
                'Términos de uso',
                'Al usar esta app te comprometés a publicar información veraz sobre '
                    'tus productos y a usar el chat de forma respetuosa. La app actúa '
                    'solo como conector entre comprador y vendedor; el acuerdo de '
                    'compraventa es responsabilidad de ambas partes.',
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTextDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(content)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }
}
