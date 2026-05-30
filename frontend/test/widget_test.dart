import 'package:announcement_system_frontend/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const AnnouncementSystemApp());
    await tester.pump();

    expect(find.text('Community Announcements'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
  });
}
