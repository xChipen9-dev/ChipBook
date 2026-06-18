import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/ui/app_snackbar.dart';
import '../../providers/auth_provider.dart';
import 'registro_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool ocultarPassword = true;

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> login() async {
    final auth = context.read<AuthProvider>();

    final error = await auth.login(
      email: emailCtrl.text.trim(),
      password: passwordCtrl.text,
    );

    if (!mounted) return;

    if (error != null) {
      AppSnackbar.error(context, error);
      return;
    }

    AppSnackbar.success(context, 'Sesión iniciada correctamente');

    await Future.delayed(const Duration(milliseconds: 250));

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final compact = width < 980;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: compact
                  ? Column(
                      children: const [
                        _AuthInfoPanel(),
                        SizedBox(height: 20),
                        _LoginCard(),
                      ],
                    )
                  : const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: _AuthInfoPanel(),
                        ),
                        SizedBox(width: 24),
                        SizedBox(
                          width: 460,
                          child: _LoginCard(),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AuthInfoPanel extends StatelessWidget {
  const _AuthInfoPanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFC),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            blurRadius: 24,
            offset: const Offset(0, 12),
            color: Colors.black.withOpacity(0.06),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFC9975B).withOpacity(0.15),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'CHIPBOOK ACCESS',
              style: TextStyle(
                color: Color(0xFF23344D),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Tu cuenta, tu biblioteca.',
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w800,
              color: Color(0xFF23344D),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Guarda favoritos, consulta tus pedidos y disfruta de una experiencia de compra elegante y profesional.',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF6B7280),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 22),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.network(
              'https://images.unsplash.com/photo-1516979187457-637abb4f9353?q=80&w=1400&auto=format&fit=crop',
              height: 340,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginCard extends StatefulWidget {
  const _LoginCard();

  @override
  State<_LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<_LoginCard> {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  bool ocultarPassword = true;

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final auth = context.read<AuthProvider>();

    final error = await auth.login(
      email: emailCtrl.text.trim(),
      password: passwordCtrl.text,
    );

    if (!mounted) return;

    if (error != null) {
      AppSnackbar.error(context, error);
      return;
    }

    AppSnackbar.success(context, 'Sesión iniciada correctamente');

    await Future.delayed(const Duration(milliseconds: 250));

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFC),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            blurRadius: 24,
            offset: const Offset(0, 12),
            color: Colors.black.withOpacity(0.06),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 106,
            height: 106,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF23344D),
                  Color(0xFF506680),
                ],
              ),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: Colors.white,
              size: 44,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'ChipBook',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF23344D),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Inicia sesión para acceder a tus favoritos, pedidos y carrito.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF6B7280),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 26),
          TextField(
            controller: emailCtrl,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.mail_outline),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: passwordCtrl,
            obscureText: ocultarPassword,
            decoration: InputDecoration(
              labelText: 'Contraseña',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    ocultarPassword = !ocultarPassword;
                  });
                },
                icon: Icon(
                  ocultarPassword ? Icons.visibility_off : Icons.visibility,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: auth.isLoading ? null : _login,
              child: const Text('Entrar'),
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RegistroPage(),
                ),
              );
            },
            child: const Text('Crear cuenta'),
          ),
        ],
      ),
    );
  }
}