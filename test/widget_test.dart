import 'package:flutter_test/flutter_test.dart';

import 'package:tp2/main.dart';

void main() {
  testWidgets('MoviesApp loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MoviesApp());

    expect(find.text('Movies App'), findsOneWidget);
    expect(find.text('Partie 1'), findsOneWidget);
    expect(find.text('Partie 2'), findsOneWidget);
  });
}
