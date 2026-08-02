import 'package:flutter_test/flutter_test.dart';
import 'package:interest_master/main.dart';

void main() {
  testWidgets('Interest Master launches successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const InterestMasterApp());
    await tester.pumpAndSettle();

    expect(find.text('Interest Master'), findsWidgets);
    expect(find.text('Principal Amount'), findsOneWidget);
    expect(find.text('Simple Interest'), findsWidgets);
    expect(find.text('Loan Start Date'), findsOneWidget);
  });
}
