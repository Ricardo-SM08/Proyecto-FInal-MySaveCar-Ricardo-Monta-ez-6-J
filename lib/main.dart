import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/routing/app_router.dart';
import 'providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // IMPORTANTE: Asegúrate de correr 'flutterfire configure' en la terminal 
  // antes de descomentar esta línea, de lo contrario la app crasheará.
  // await Firebase.initializeApp();
// Recuerda importar el archivo en la parte superior:
// import 'providers/listings_provider.dart';

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ListingsProvider()), // <--- NUEVO
      ],
      child: const MySaveCarApp(),
    ),
  );
}

class MySaveCarApp extends StatelessWidget {
  const MySaveCarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MySaveCar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: AppRouter.createRouter(context),
    );
  }
}