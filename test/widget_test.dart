import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:demo_app/src/app/waste_management_app.dart';

void main() {
  testWidgets('Login screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: WasteManagementApp()));
    await tester.pump();

    expect(find.text('Login'), findsWidgets);
    expect(find.text('Welcome back to Waste Management'), findsOneWidget);
    expect(find.text('Don\'t have an account? Register'), findsOneWidget);
  });
}
