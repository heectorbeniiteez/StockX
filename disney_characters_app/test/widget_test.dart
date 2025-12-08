import 'package:flutter_test/flutter_test.dart';
import 'package:disney_characters_app/main.dart';

void main() {
  testWidgets('DisneyApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DisneyApp());

    expect(find.text('Disney Characters'), findsOneWidget);
  });
}
