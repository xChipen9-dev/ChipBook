import 'package:flutter/material.dart';

import '../../core/ui/app_snackbar.dart';
import '../../modelos/libro.dart';
import '../../servicios/libro_servicio.dart';

class FormularioLibroPage extends StatefulWidget {
  final Book? libro;

  const FormularioLibroPage({super.key, this.libro});

  @override
  State<FormularioLibroPage> createState() => _FormularioLibroPageState();
}

class _FormularioLibroPageState extends State<FormularioLibroPage> {
  final _formKey = GlobalKey<FormState>();
  final _servicio = LibroServicio();

  late TextEditingController _tituloCtrl;
  late TextEditingController _autorCtrl;
  late TextEditingController _descripcionCtrl;
  late TextEditingController _precioCtrl;
  late TextEditingController _categoriaCtrl;
  late TextEditingController _imagenUrlCtrl;
  late TextEditingController _stockCtrl;

  bool _destacado = false;
  bool _guardando = false;

  bool get esEdicion => widget.libro != null;

  @override
  void initState() {
    super.initState();

    final libro = widget.libro;

    _tituloCtrl = TextEditingController(text: libro?.titulo ?? '');
    _autorCtrl = TextEditingController(text: libro?.autor ?? '');
    _descripcionCtrl = TextEditingController(text: libro?.descripcion ?? '');
    _precioCtrl = TextEditingController(
      text: libro != null ? libro.precio.toString() : '',
    );
    _categoriaCtrl = TextEditingController(text: libro?.categoria ?? '');
    _imagenUrlCtrl = TextEditingController(text: libro?.imagenUrl ?? '');
    _stockCtrl = TextEditingController(
      text: libro != null ? libro.stock.toString() : '',
    );
    _destacado = libro?.destacado ?? false;
  }

  @override
  void dispose() {
    _tituloCtrl.dispose();
    _autorCtrl.dispose();
    _descripcionCtrl.dispose();
    _precioCtrl.dispose();
    _categoriaCtrl.dispose();
    _imagenUrlCtrl.dispose();
    _stockCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _guardando = true;
    });

    try {
      if (esEdicion) {
        await _servicio.actualizarLibro(
          id: widget.libro!.id,
          titulo: _tituloCtrl.text.trim(),
          autor: _autorCtrl.text.trim(),
          descripcion: _descripcionCtrl.text.trim(),
          precio: double.parse(_precioCtrl.text.trim()),
          categoria: _categoriaCtrl.text.trim(),
          imagenUrl: _imagenUrlCtrl.text.trim(),
          stock: int.parse(_stockCtrl.text.trim()),
          destacado: _destacado,
        );
      } else {
        await _servicio.agregarLibro(
          titulo: _tituloCtrl.text.trim(),
          autor: _autorCtrl.text.trim(),
          descripcion: _descripcionCtrl.text.trim(),
          precio: double.parse(_precioCtrl.text.trim()),
          categoria: _categoriaCtrl.text.trim(),
          imagenUrl: _imagenUrlCtrl.text.trim(),
          stock: int.parse(_stockCtrl.text.trim()),
          destacado: _destacado,
        );
      }

      if (!mounted) return;

      AppSnackbar.success(
        context,
        esEdicion
            ? 'Libro actualizado correctamente'
            : 'Libro añadido correctamente',
      );

      Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;

      AppSnackbar.error(
        context,
        'Ha ocurrido un error al guardar el libro',
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  InputDecoration _decoracion(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final compact = width < 980;

    return Scaffold(
      appBar: AppBar(
        title: Text(esEdicion ? 'Editar libro' : 'Añadir libro'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: compact
                ? Column(
                    children: [
                      const _FormInfoPanel(),
                      const SizedBox(height: 20),
                      _buildFormCard(),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: _FormInfoPanel(),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: _buildFormCard(),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormCard() {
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
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _tituloCtrl,
              decoration: _decoracion(
                'Título',
                icon: Icons.menu_book_outlined,
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Introduce el título' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _autorCtrl,
              decoration: _decoracion(
                'Autor',
                icon: Icons.person_outline,
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Introduce el autor' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _descripcionCtrl,
              maxLines: 3,
              decoration: _decoracion(
                'Descripción',
                icon: Icons.description_outlined,
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Introduce la descripción'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _precioCtrl,
              decoration: _decoracion(
                'Precio',
                icon: Icons.euro_outlined,
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Introduce el precio';
                }
                if (double.tryParse(value.trim()) == null) {
                  return 'Precio no válido';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _categoriaCtrl,
              decoration: _decoracion(
                'Categoría',
                icon: Icons.local_offer_outlined,
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Introduce la categoría'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _imagenUrlCtrl,
              decoration: _decoracion(
                'URL de imagen',
                icon: Icons.image_outlined,
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _stockCtrl,
              decoration: _decoracion(
                'Stock',
                icon: Icons.inventory_2_outlined,
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Introduce el stock';
                }
                if (int.tryParse(value.trim()) == null) {
                  return 'Stock no válido';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF8F4EE),
                borderRadius: BorderRadius.circular(20),
              ),
              child: SwitchListTile(
                title: const Text(
                  'Marcar como destacado',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF23344D),
                  ),
                ),
                subtitle: const Text(
                  'Este libro podrá resaltarse visualmente en la tienda.',
                ),
                value: _destacado,
                onChanged: (value) {
                  setState(() {
                    _destacado = value;
                  });
                },
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _guardando ? null : _guardar,
                child: _guardando
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        esEdicion ? 'Guardar cambios' : 'Añadir libro',
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormInfoPanel extends StatelessWidget {
  const _FormInfoPanel();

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
          const Text(
            'Gestiona el catálogo',
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF23344D),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Desde aquí puedes añadir nuevas lecturas, actualizar información del catálogo y destacar títulos importantes.',
            style: TextStyle(
              color: Color(0xFF6B7280),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F4EE),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _FormBenefit(text: 'Añade nuevos libros fácilmente'),
                SizedBox(height: 10),
                _FormBenefit(text: 'Edita datos del catálogo en segundos'),
                SizedBox(height: 10),
                _FormBenefit(text: 'Destaca títulos para la home'),
              ],
            ),
          ),
          const SizedBox(height: 22),
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.network(
              'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?q=80&w=1400&auto=format&fit=crop',
              height: 330,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}

class _FormBenefit extends StatelessWidget {
  final String text;

  const _FormBenefit({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.check_circle_outline, color: Color(0xFFC9975B)),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}