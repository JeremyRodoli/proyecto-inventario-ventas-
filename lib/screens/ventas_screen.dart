import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import 'historial_screen.dart';

class VentasScreen extends StatefulWidget {
  const VentasScreen({super.key});

  @override
  State<VentasScreen> createState() => _VentasScreenState();
}

class _VentasScreenState extends State<VentasScreen> {
  List<Map<String, dynamic>> _productos = [];
  int? _productoSeleccionadoId;
  final TextEditingController _cantidadController = TextEditingController();
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarProductos();
  }

  Future<void> _cargarProductos() async {

    final productos = await DatabaseHelper.instance.getProducts();
    setState(() {
      _productos = productos;
      _cargando = false;
    });
  }

  Future<void> _realizarVenta() async {
    if (_productoSeleccionadoId == null || _cantidadController.text.isEmpty) {
      _mostrarMensaje('Por favor, selecciona un producto y una cantidad');
      return;
    }

    final cantidad = int.parse(_cantidadController.text);

    try {

      await DatabaseHelper.instance.registerSale(
        productoId: _productoSeleccionadoId!,
        cantidad: cantidad,
      );

      _mostrarMensaje('Venta realizada con éxito', esError: false);
      _cantidadController.clear();
      _productoSeleccionadoId = null;
      _cargarProductos(); // Recargar para actualizar el stock en pantalla

    } catch (e) {

      String errorLimpio = e.toString().replaceFirst('Exception: ', '');
      _mostrarMensaje('Error: $errorLimpio');
    }
  }

  void _mostrarMensaje(String mensaje, {bool esError = true}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(esError ? 'Aviso' : 'Éxito'),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar Venta'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HistorialScreen()),
              );
            },
          )
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_productos.isEmpty)
              const Text('No hay productos. Pídele al Integrante 4 que agregue uno.')
            else
              DropdownButtonFormField<int>(
                decoration: const InputDecoration(
                  labelText: 'Seleccionar Producto',
                  border: OutlineInputBorder(),
                ),
                value: _productoSeleccionadoId,
                items: _productos.map((producto) {
                  return DropdownMenuItem<int>(
                    value: producto['id'] as int,
                    child: Text('${producto['nombre']} - Stock: ${producto['stock']}'),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _productoSeleccionadoId = value;
                  });
                },
              ),
            const SizedBox(height: 16),
            TextField(
              controller: _cantidadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cantidad a vender',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: _realizarVenta,
              icon: const Icon(Icons.shopping_cart_checkout),
              label: const Text('CONFIRMAR VENTA', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}