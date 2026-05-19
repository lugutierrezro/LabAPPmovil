class Producto {
  final String id;
  final String nombre;
  final double precio;
  final String? fotoUrl;

  Producto({
    required this.id,
    required this.nombre,
    required this.precio,
    this.fotoUrl,
  });

  // Convert a Producto into a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'precio': precio,
      'fotoUrl': fotoUrl,
    };
  }

  // Create a Producto from a Map
  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      precio: (map['precio'] ?? 0.0).toDouble(),
      fotoUrl: map['fotoUrl'],
    );
  }
}
