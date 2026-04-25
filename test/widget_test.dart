import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_calculadora/main.dart';

void main() {
  testWidgets('Calculator display test', (WidgetTester tester) async {
    // Cargamos la aplicación con el nombre correcto de la clase
    await tester.pumpWidget(const RetroProgrammerCalc());

    // Verificamos que al menos aparezca el número 3 (que es tu valor inicial)
    expect(find.text('3'), findsOneWidget);
  });
}