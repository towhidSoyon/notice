import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:notices/core/localization/locale_constants.dart';
import 'package:notices/features/notices/domain/entities/notice.dart';
import 'package:notices/features/notices/domain/repositories/notice_repository.dart';
import 'package:notices/features/notices/presentation/screens/notices_screen.dart';
import 'package:notices/features/notices/presentation/widgets/filter_chips_bar.dart';
import 'package:notices/features/notices/presentation/widgets/notice_card.dart';
import 'package:notices/features/notices/presentation/widgets/unread_count_badge.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeNoticeRepository implements NoticeRepository {
  final List<Notice> _notices = [
    Notice(
      id: 'n_001',
      category: 'classes',
      titleEn: 'Math Class Moved',
      titleBn: 'গণিত ক্লাস স্থানান্তরিত',
      bodyEn: 'Math class will be held in Room 101.',
      bodyBn: 'গণিত ক্লাস রুম ১০১ এ অনুষ্ঠিত হবে।',
      publishedAt: DateTime.parse('2025-05-10T09:00:00Z'),
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: 'exams',
      titleEn: 'Physics Exam Schedule',
      titleBn: 'পদার্থবিজ্ঞান পরীক্ষার সময়সূচী',
      bodyEn: 'Exam starts at 10 AM.',
      bodyBn: 'পরীক্ষা সকাল ১০ টায় শুরু।',
      publishedAt: DateTime.parse('2025-05-09T14:30:00Z'),
      isRead: true,
    ),
  ];

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    if (unreadOnly) {
      return _notices.where((n) => !n.isRead).toList();
    }
    return _notices;
  }

  @override
  Future<Notice> markAsRead(String id) async {
    final index = _notices.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notices[index] = _notices[index].copyWith(isRead: true);
      return _notices[index];
    }
    throw Exception('Notice not found');
  }

  @override
  Future<int> markAllAsRead() async {
    int count = 0;
    for (var i = 0; i < _notices.length; i++) {
      if (!_notices[i].isRead) {
        _notices[i] = _notices[i].copyWith(isRead: true);
        count++;
      }
    }
    return count;
  }
}

void main() {
  late FakeNoticeRepository fakeRepository;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    await initializeDateFormatting('en');
    await initializeDateFormatting('bn');
  });

  setUp(() {
    fakeRepository = FakeNoticeRepository();
  });

  Widget buildTestApp() {
    return EasyLocalization(
      supportedLocales: LocaleConstants.supportedLocales,
      path: LocaleConstants.path,
      fallbackLocale: LocaleConstants.fallbackLocale,
      child: ProviderScope(
        overrides: [noticeRepositoryProvider.overrideWithValue(fakeRepository)],
        child: const MaterialApp(home: NoticesScreen()),
      ),
    );
  }

  testWidgets('NoticesScreen renders filters, badges, and notice cards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    expect(find.byType(FilterChipsBar), findsOneWidget);
    expect(find.byType(UnreadCountBadge), findsOneWidget);
    expect(find.byType(NoticeCard), findsNWidgets(2));

    // Tap on unread notice card to expand
    await tester.tap(find.text('Math Class Moved'));
    await tester.pumpAndSettle();

    // Verify body content is visible
    expect(find.text('Math class will be held in Room 101.'), findsOneWidget);
  });
}
