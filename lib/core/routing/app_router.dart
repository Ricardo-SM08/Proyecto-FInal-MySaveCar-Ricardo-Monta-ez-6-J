import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../providers/auth_provider.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/listings/screens/create_listing_screen.dart';

class AppRouter {
  static GoRouter createRouter(BuildContext context) {
    final authProvider = context.read<AuthProvider>();

    return GoRouter(
      initialLocation: '/home',
      refreshListenable: authProvider,
      redirect: (context, state) {
        final isAuthenticated = authProvider.isAuthenticated;
        final isGoingToLogin = state.matchedLocation == '/login';

        if (!isAuthenticated && !isGoingToLogin) return '/login';
        if (isAuthenticated && isGoingToLogin) return '/home';
        return null; // Deja que siga su ruta normal
      },
      routes: [
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
          ),
          
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        
        ),
        GoRoute(
          path: '/create-listing',
          builder: (context, state) => const CreateListingScreen(),
        ),
      ],
    );
  }
}