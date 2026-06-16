import 'package:flutter_test/flutter_test.dart';
import 'package:animoo_alpha/main.dart';

void main() {
  testWidgets('App builds without error', (WidgetTester tester) async {
    await tester.pumpWidget(const AnimoApp());
    expect(find.text('Animo'), findsOneWidget);
  });
}
