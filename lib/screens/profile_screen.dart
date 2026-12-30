import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.base,
      appBar: AppBar(
        title: const Text('Perfil'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar y datos básicos
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Nombre de usuario',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'usuario@ejemplo.com',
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
            // Información personal
            const Text(
              'Información personal',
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
                leading: const Icon(Icons.email, color: AppColors.textSecondary),
                title: const Text('Correo electrónico'),
                subtitle: const Text('usuario@ejemplo.com'),
                trailing: IconButton(
                  icon: const Icon(Icons.edit, color: AppColors.accent),
                  onPressed: () {
                    // TODO: editar perfil
                  },
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on, color: AppColors.textSecondary),
                title: const Text('Ubicación'),
                subtitle: const Text('Ciudad, País'),
                trailing: IconButton(
                  icon: const Icon(Icons.edit, color: AppColors.accent),
                  onPressed: () {
                    // TODO: editar ubicación
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Opciones
            const Text(
              'Opciones',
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
                leading: const Icon(Icons.settings, color: AppColors.textSecondary),
                title: const Text('Configuración'),
                trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                onTap: () {
                  // TODO: navegar a configuración
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.help_outline, color: AppColors.textSecondary),
                title: const Text('Ayuda y soporte'),
                trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                onTap: () {
                  // TODO: navegar a ayuda
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline, color: AppColors.textSecondary),
                title: const Text('Acerca de'),
                trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                onTap: () {
                  // TODO: mostrar información de la app
                },
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  // TODO: cerrar sesión
                },
                icon: const Icon(Icons.logout, color: AppColors.error),
                label: const Text(
                  'Cerrar sesión',
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
