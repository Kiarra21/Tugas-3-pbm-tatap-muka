import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:tugas3pbm/core/app_text.dart';
import 'package:tugas3pbm/main.dart';

void main() {
  testWidgets('shows field notes composer', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text(AppText.appName), findsOneWidget);
    expect(find.text(AppText.takePhoto), findsOneWidget);
    expect(find.text(AppText.save), findsOneWidget);
  });
}
