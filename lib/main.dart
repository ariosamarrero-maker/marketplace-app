import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'theme/app_theme.dart';
import 'services/supabase_service.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/role_selection_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/owner_home_screen.dart';
import 'screens/client_home_screen.dart';
import 'screens/publish_product_screen.dart';
import 'screens/my_products_screen.dart';
import 'screens/search_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/alerts_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SupabaseService.init();

  runApp(const MarketplaceApp());
}

class MarketplaceApp extends StatelessWidget {
  const MarketplaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Marketplace',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingScreen(),
        '/role-selection': (_) => const RoleSelectionScreen(),
        '/login': (_) => const LoginScreen(role: 'client'),
        '/register': (_) => const RegisterScreen(role: 'client'),
        '/owner-home': (_) => const OwnerHomeScreen(),
        '/client-home': (_) => const ClientHomeScreen(),
        '/publish-product': (_) => const PublishProductScreen(),
        '/my-products': (_) => const MyProductsScreen(),
        '/search': (_) => const SearchScreen(),
        '/favorites': (_) => const FavoritesScreen(),
        '/alerts': (_) => const AlertsScreen(),
        '/chat': (_) => const ChatScreen(),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}
