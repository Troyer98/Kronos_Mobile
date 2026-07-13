import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kronos_mobile/core/services/storage_service.dart';
import 'package:kronos_mobile/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.instance.init();
  });

  testWidgets('KronosApp renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const KronosApp());
    await tester.pump(const Duration(seconds: 3));

    expect(find.byType(KronosApp), findsOneWidget);
  });
}
