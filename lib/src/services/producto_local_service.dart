import 'package:flutter/material.dart';
import '../models/producto.dart';

class ProductoLocalService {
  // Singleton pattern
  static final ProductoLocalService _instance = ProductoLocalService._internal();
  factory ProductoLocalService() => _instance;
  ProductoLocalService._internal();

  // Reactive notifier containing the list of products
  final ValueNotifier<List<Producto>> productosNotifier = ValueNotifier<List<Producto>>([]);

  // Helper getter to access current products
  List<Producto> get productos => productosNotifier.value;

  // Add a new product to the list and notify listeners
  void agregarProducto(Producto producto) {
    productosNotifier.value = List.from(productosNotifier.value)..add(producto);
  }
}
