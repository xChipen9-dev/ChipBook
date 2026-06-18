import 'package:flutter/material.dart';

import '../core/ui/app_snackbar.dart';
import '../servicios/newsletter_servicio.dart';

class NewsletterBlock extends StatefulWidget {
  const NewsletterBlock({super.key});

  @override
  State<NewsletterBlock> createState() => _NewsletterBlockState();
}

class _NewsletterBlockState extends State<NewsletterBlock> {
  final TextEditingController _emailCtrl = TextEditingController();
  final NewsletterServicio _newsletterServicio = NewsletterServicio();

  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _suscribirse() async {
    setState(() {
      _loading = true;
    });

    try {
      final error = await _newsletterServicio.suscribirEmail(_emailCtrl.text);

      if (!mounted) return;

      if (error != null) {
        AppSnackbar.error(context, error);
      } else {
        _emailCtrl.clear();
        AppSnackbar.success(
          context,
          'Te has suscrito correctamente a la newsletter',
        );
      }
    } catch (_) {
      if (!mounted) return;
      AppSnackbar.error(
        context,
        'Ha ocurrido un error al guardar tu suscripción',
      );
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFC),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 10),
            color: Colors.black.withOpacity(0.05),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 900;

          return compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'No te pierdas nuevas lecturas y recomendaciones',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF23344D),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Recibe novedades, libros destacados y promociones especiales en tu email.',
                    ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: _emailCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Tu correo electrónico',
                        prefixIcon: Icon(Icons.mail_outline),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _loading ? null : _suscribirse,
                        child: _loading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('Suscribirme'),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    const Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'No te pierdas nuevas lecturas y recomendaciones',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF23344D),
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Recibe novedades, libros destacados y promociones especiales en tu email.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      flex: 4,
                      child: TextField(
                        controller: _emailCtrl,
                        decoration: const InputDecoration(
                          hintText: 'Tu correo electrónico',
                          prefixIcon: Icon(Icons.mail_outline),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 170,
                      child: FilledButton(
                        onPressed: _loading ? null : _suscribirse,
                        child: _loading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Text('Suscribirme'),
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}