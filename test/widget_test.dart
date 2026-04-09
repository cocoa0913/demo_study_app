import 'package:flutter_test/flutter_test.dart';

import 'package:demo_study_app/main.dart';

void main() {
  testWidgets('App boots and shows package cards', (WidgetTester tester) async {
    await tester.pumpWidget(const DemoStudyApp());
    await tester.pumpAndSettle();

    expect(find.text('Taehyung님의 패키지'), findsOneWidget);
    expect(find.text('Foo님의 패키지'), findsOneWidget);
  });
}
