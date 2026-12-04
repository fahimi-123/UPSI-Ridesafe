import 'package:flutter_test/flutter_test.dart';
import 'package:upsi_project/main.dart';

void main() {
  testWidgets('UPSI RideSafe app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const UpsiRideSafeApp());
    expect(find.byType(UpsiRideSafeApp), findsOneWidget);
  });
}
