import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/view/abundant_view.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AbundantApp());

    expect(find.text('Ingrese un número entero positivo:'), findsOneWidget);
    expect(find.text('Verificar'), findsOneWidget);
  });
}
