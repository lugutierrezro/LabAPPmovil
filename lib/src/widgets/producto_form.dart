import 'package:flutter/material.dart';

class ProductoForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nombreController;
  final TextEditingController precioController;

  const ProductoForm({
    super.key,
    required this.formKey,
    required this.nombreController,
    required this.precioController,
  });

  @override
  State<ProductoForm> createState() => _ProductoFormState();
}

class _ProductoFormState extends State<ProductoForm> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _crearNombre(),
          const SizedBox(height: 24),
          _crearPrecio(),
        ],
      ),
    );
  }

  Widget _crearNombre() {
    return TextFormField(
      controller: widget.nombreController,
      textCapitalization: TextCapitalization.sentences,
      style: const TextStyle(fontSize: 16, color: Colors.black87),
      decoration: InputDecoration(
        labelText: 'Nombre del Producto',
        hintText: 'Ej. Cafetera Eléctrica',
        labelStyle: TextStyle(color: Colors.deepPurple.shade700, fontWeight: FontWeight.w600),
        prefixIcon: const Icon(Icons.shopping_bag_outlined, color: Colors.deepPurple),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide(color: Colors.deepPurple.shade100, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(color: Colors.deepPurple, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(color: Colors.red, width: 2.0),
        ),
        filled: true,
        fillColor: Colors.deepPurple.shade50.withAlpha(51),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'El nombre es obligatorio';
        }
        if (value.trim().length < 3) {
          return 'Debe tener al menos 3 caracteres';
        }
        return null;
      },
    );
  }

  Widget _crearPrecio() {
    return TextFormField(
      controller: widget.precioController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(fontSize: 16, color: Colors.black87),
      decoration: InputDecoration(
        labelText: 'Precio del Producto',
        hintText: 'Ej. 150.00',
        labelStyle: TextStyle(color: Colors.deepPurple.shade700, fontWeight: FontWeight.w600),
        prefixIcon: const Icon(Icons.monetization_on_outlined, color: Colors.deepPurple),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: BorderSide(color: Colors.deepPurple.shade100, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(color: Colors.deepPurple, width: 2.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
          borderSide: const BorderSide(color: Colors.red, width: 2.0),
        ),
        filled: true,
        fillColor: Colors.deepPurple.shade50.withAlpha(51),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'El precio es obligatorio';
        }
        final numValue = double.tryParse(value);
        if (numValue == null) {
          return 'Ingrese un número válido';
        }
        if (numValue <= 0) {
          return 'El precio debe ser mayor a 0';
        }
        return null;
      },
    );
  }
}
