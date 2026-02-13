import 'package:flutter_test/flutter_test.dart';
import 'package:usframe/main.dart';

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const UsFrameApp());

    expect(find.text('UsFrame'), findsOneWidget);
  });
}
