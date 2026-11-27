import 'package:flutter_test/flutter_test.dart';
import 'package:inventarioventas/main.dart';

void main() {
  testWidgets('Prueba basica de la app', (WidgetTester tester) async {

    await tester.pumpWidget(const InventarioApp());

    expect(find.text('Registrar Venta'), findsOneWidget);
  });
}