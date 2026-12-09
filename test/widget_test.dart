import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notices/app.dart';
import 'package:notices/core/localization/locale_constants.dart';
import 'package:notices/core/storage/shared_prefs_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('NoticeApp initializes and renders successfully', (
    WidgetTester tester,
  ) async {
    final sharedPreferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: LocaleConstants.supportedLocales,
        path: LocaleConstants.path,
        fallbackLocale: LocaleConstants.fallbackLocale,
        child: ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(sharedPreferences),
          ],
          child: const NoticeApp(),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.byType(NoticeApp), findsOneWidget);
  });
}
