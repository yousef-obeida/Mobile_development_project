import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('shows the contact card', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Contact'), findsOneWidget);
    expect(find.text('Ahmed Ali'), findsOneWidget);
    expect(find.text('Flutter Student'), findsOneWidget);
    expect(find.text('091 234 5678'), findsOneWidget);
  });
}
