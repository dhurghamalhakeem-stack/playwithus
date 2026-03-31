import 'package:flutter_test/flutter_test.dart';

import 'package:playwithus/app.dart';

void main() {
  testWidgets('PlayJoin splash screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(const PlayJoinApp());

    expect(find.text('PlayJoin'), findsOneWidget);
    expect(find.textContaining('Find open football matches'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
  });
}
