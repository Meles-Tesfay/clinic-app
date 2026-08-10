import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clinic_app/main.dart';

void main() {
  testWidgets('ClinicApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ClinicApp(),
      ),
    );
    await tester.pumpAndSettle();
    // Should show the login screen by default
    expect(find.text('MediClinic'), findsWidgets);
  });
}
