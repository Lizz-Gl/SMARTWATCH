import 'package:flutter_test/flutter_test.dart';
import 'package:smartwatch_/main.dart';

void main() {
  testWidgets('La aplicación inicia correctamente', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SmartWatchNotesApp());

    expect(find.byType(SmartWatchNotesApp), findsOneWidget);
  });
}
