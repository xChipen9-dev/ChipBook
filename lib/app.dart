import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/carrito_provider.dart';
import 'providers/favorito_provider.dart';
import 'providers/libro_provider.dart';
import 'providers/pedido_provider.dart';
import 'servicios/auth_servicio.dart';
import 'servicios/favorito_servicio.dart';
import 'servicios/libro_servicio.dart';
import 'servicios/pedido_servicio.dart';
import 'vistas/home/home_page.dart';

class ChipBookApp extends StatelessWidget {
  const ChipBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF23344D);
    const surface = Color(0xFFFFFDFC);
    const background = Color(0xFFF7F3EE);
    const accent = Color(0xFFC9975B);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(AuthServicio()),
        ),
        ChangeNotifierProvider<LibroProvider>(
          create: (_) => LibroProvider(LibroServicio()),
        ),
        ChangeNotifierProvider<CarritoProvider>(
          create: (_) => CarritoProvider(),
        ),
        ChangeNotifierProvider<PedidoProvider>(
          create: (_) => PedidoProvider(PedidoServicio()),
        ),
        ChangeNotifierProvider<FavoritoProvider>(
          create: (_) => FavoritoProvider(FavoritoServicio()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'ChipBook',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: primary,
            brightness: Brightness.light,
            primary: primary,
            secondary: accent,
            surface: surface,
          ),
          scaffoldBackgroundColor: background,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            foregroundColor: Color(0xFF23344D),
            elevation: 0,
          ),
          cardTheme: CardThemeData(
            color: surface,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            shadowColor: Colors.black26,
            margin: EdgeInsets.zero,
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFFFFFDFC),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 16,
            ),
            hintStyle: const TextStyle(color: Color(0xFF8A94A6)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFFE8E0D5)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFFE8E0D5)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(
                color: Color(0xFFC9975B),
                width: 1.4,
              ),
            ),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              backgroundColor: primary,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          outlinedButtonTheme: OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(
              foregroundColor: primary,
              side: const BorderSide(color: Color(0xFFE5DDD2)),
              minimumSize: const Size(0, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          textTheme: const TextTheme(
            headlineLarge: TextStyle(
              color: Color(0xFF1F2937),
              fontWeight: FontWeight.w800,
            ),
            headlineMedium: TextStyle(
              color: Color(0xFF1F2937),
              fontWeight: FontWeight.w800,
            ),
            titleLarge: TextStyle(
              color: Color(0xFF1F2937),
              fontWeight: FontWeight.w700,
            ),
            bodyLarge: TextStyle(
              color: Color(0xFF374151),
            ),
            bodyMedium: TextStyle(
              color: Color(0xFF6B7280),
            ),
          ),
        ),
        home: const AuthGate(),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    if (auth.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return const HomePage();
  }
}