import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart';

class HistorialScreen extends StatefulWidget {
  const HistorialScreen({super.key});

  @override
  State<HistorialScreen> createState() => _HistorialScreenState();
}

class _HistorialScreenState extends State<HistorialScreen> {
  List<Map<String, dynamic>> _historial = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarHistorial();
  }

  Future<void> _cargarHistorial() async {

    final historial = await DatabaseHelper.instance.getSalesHistory();
    setState(() {
      _historial = historial;
      _cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Ventas'),
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _historial.isEmpty
          ? const Center(child: Text('No hay ventas registradas'))
          : ListView.builder(
        itemCount: _historial.length,
        itemBuilder: (context, index) {
          final venta = _historial[index];

          DateTime fecha = DateTime.parse(venta['fecha']);
          String fechaFormateada = DateFormat('dd/MM/yyyy HH:mm').format(fecha);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.receipt, color: Colors.green),

              title: Text(venta['producto']),
              subtitle: Text('Cantidad: ${venta['cantidad']} | $fechaFormateada'),
              trailing: Text(
                'RD\$${venta['total']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
      ),
    );
  }
}