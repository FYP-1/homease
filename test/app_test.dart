import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homease/homease_app.dart';

void main() {
  test('overlap, contact privacy, and verification deletion rules', () {
    final c = DemoController();
    addTearDown(c.dispose);
    c.change('BK-101', Status.accepted);
    expect(() => c.change('BK-102', Status.accepted), throwsStateError);
    expect(c.contactAllowed(Role.provider, c.find('BK-103')), isTrue);
    c.change('BK-103', Status.completed);
    expect(c.contactAllowed(Role.provider, c.find('BK-103')), isFalse);
    expect(() => c.verifyDemo(true, deleted: false), throwsStateError);
  });

  testWidgets('provider and admin login navigation', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: HomeaseMobileApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue as Service Provider'));
    await tester.pumpAndSettle();
    expect(find.text('Bookings & requests'), findsOneWidget);

    await tester.pumpWidget(const ProviderScope(child: AdminPortalApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign in to demo portal'));
    await tester.pumpAndSettle();
    expect(find.text('Admin portal'), findsOneWidget);
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Sana Plumbing'), findsOneWidget);
  });
}
