import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  Future<void> _openUrl(BuildContext context, Uri uri) async {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir el enlace')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.base,
      appBar: AppBar(
        title: const Text('Ayuda y soporte'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Preguntas frecuentes',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          const _FaqTile(
            question: '¿Cómo publico un producto?',
            answer: 'Desde tu panel de dueño, tocá "Publicar producto" y completá '
                'título, precio, categoría y fotos.',
          ),
          const _FaqTile(
            question: '¿Cómo creo una alerta?',
            answer: 'En la pestaña Alertas, tocá el botón + y definí una palabra '
                'clave o un precio máximo. Te avisamos cuando aparezca algo así.',
          ),
          const _FaqTile(
            question: '¿Cómo contacto a un vendedor?',
            answer: 'Abrí el detalle del producto y tocá "Contactar": se abre un '
                'chat directo dentro de la app.',
          ),
          const SizedBox(height: 24),
          const Text(
            'Contacto directo',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.chat, color: AppColors.accent),
              title: const Text('WhatsApp de soporte'),
              subtitle: const Text('Respuesta en horario laboral'),
              trailing: const Icon(Icons.open_in_new, color: AppColors.textSecondary),
              onTap: () => _openUrl(
                context,
                Uri.parse(
                  'https://wa.me/0000000000?text=Hola%2C%20necesito%20ayuda%20con%20la%20app',
                ),
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.email_outlined, color: AppColors.accent),
              title: const Text('Escribinos un correo'),
              subtitle: const Text('soporte@marketplace.app'),
              trailing: const Icon(Icons.open_in_new, color: AppColors.textSecondary),
              onTap: () => _openUrl(
                context,
                Uri(
                  scheme: 'mailto',
                  path: 'soporte@marketplace.app',
                  query: 'subject=Ayuda con la app',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  final String question;
  final String answer;

  const _FaqTile({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            answer,
            style: const TextStyle(
              fontFamily: 'Inter',
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
