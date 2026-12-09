import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:notices/features/notices/data/datasources/mock_api_debug_controller.dart';
import 'package:notices/features/notices/data/datasources/mock_notice_interceptor.dart';
import 'package:notices/features/notices/data/models/notice_model.dart';
import 'package:notices/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notices/features/notices/domain/exceptions/notice_exceptions.dart';

const String sampleJson = '''
[
  {
    "id": "n_001",
    "category": "classes",
    "title_en": "Mid-Term Class Reschedule Notice",
    "title_bn": "মিড-টার্ম ক্লাস সময়সূচী পরিবর্তন নোটিশ",
    "body_en": "Please note that all CS classes are moved.",
    "body_bn": "সমস্ত কম্পিউটার সায়েন্স ক্লাস স্থানান্তরিত।",
    "published_at": "2025-05-10T09:00:00Z",
    "is_read": false
  },
  {
    "id": "n_002",
    "category": "exams",
    "title_en": "Final Examination Schedule",
    "title_bn": "চূড়ান্ত পরীক্ষা সময়সূচী",
    "body_en": "Final exam routine published.",
    "body_bn": "চূড়ান্ত পরীক্ষার রুটিন প্রকাশিত।",
    "published_at": "2025-05-09T14:30:00Z",
    "is_read": true
  }
]
''';

void main() {
  late MockApiDebugController debugController;
  late MockNoticeInterceptor interceptor;
  late Dio dio;
  late SharedPreferences sharedPreferences;
  late NoticeRepositoryImpl repository;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    sharedPreferences = await SharedPreferences.getInstance();

    debugController = MockApiDebugController();
    interceptor = MockNoticeInterceptor(
      debugController: debugController,
      initialJsonOverride: sampleJson,
    );
    dio = Dio(BaseOptions(baseUrl: 'https://api.notice101.local'));
    dio.interceptors.add(interceptor);
    repository = NoticeRepositoryImpl(
      dio: dio,
      sharedPreferences: sharedPreferences,
    );
  });

  group('NoticeModel JSON Parsing & Entity Conversion', () {
    test('NoticeModel.fromJson and toDomain convert correctly', () {
      final jsonMap =
          (jsonDecode(sampleJson) as List).first as Map<String, dynamic>;
      final model = NoticeModel.fromJson(jsonMap);

      expect(model.id, 'n_001');
      expect(model.category, 'classes');
      expect(model.titleEn, 'Mid-Term Class Reschedule Notice');
      expect(model.titleBn, 'মিড-টার্ম ক্লাস সময়সূচী পরিবর্তন নোটিশ');
      expect(model.isRead, false);

      final domainEntity = model.toDomain();
      expect(domainEntity.id, 'n_001');
      expect(domainEntity.publishedAt, DateTime.parse('2025-05-10T09:00:00Z'));
      expect(domainEntity.isRead, false);
    });
  });

  group('API Operations & NoticeRepositoryImpl', () {
    test('getNotices returns full list when unreadOnly is false', () async {
      final notices = await repository.getNotices();
      expect(notices.length, 2);
      expect(notices[0].id, 'n_001');
      expect(notices[1].id, 'n_002');
    });

    test(
      'getNotices returns unread items only when unreadOnly is true',
      () async {
        final unreadNotices = await repository.getNotices(unreadOnly: true);
        expect(unreadNotices.length, 1);
        expect(unreadNotices[0].id, 'n_001');
        expect(unreadNotices[0].isRead, false);
      },
    );

    test(
      'markAsRead updates target notice read status in memory and local storage',
      () async {
        final updatedNotice = await repository.markAsRead('n_001');
        expect(updatedNotice.id, 'n_001');
        expect(updatedNotice.isRead, true);

        final storedMap = sharedPreferences.getString(
          'notices_read_status_map',
        );
        expect(storedMap, isNotNull);
        final decoded = jsonDecode(storedMap!) as Map<String, dynamic>;
        expect(decoded['n_001'], true);

        final newRepo = NoticeRepositoryImpl(
          dio: dio,
          sharedPreferences: sharedPreferences,
        );
        final notices = await newRepo.getNotices();
        expect(notices.firstWhere((n) => n.id == 'n_001').isRead, true);
      },
    );

    test(
      'markAllAsRead updates all unread notices in memory and local storage',
      () async {
        final updatedCount = await repository.markAllAsRead();
        expect(updatedCount, 1);

        final storedMap = sharedPreferences.getString(
          'notices_read_status_map',
        );
        expect(storedMap, isNotNull);
        final decoded = jsonDecode(storedMap!) as Map<String, dynamic>;
        expect(decoded['n_001'], true);

        final unreadNotices = await repository.getNotices(unreadOnly: true);
        expect(unreadNotices, isEmpty);
      },
    );
  });

  group('Local Persistence & Edge Cases', () {
    test('Restoring read status from persisted storage', () async {
      await sharedPreferences.setString(
        'notices_read_status_map',
        jsonEncode({'n_001': true}),
      );

      final notices = await repository.getNotices();
      expect(notices.firstWhere((n) => n.id == 'n_001').isRead, true);
      expect(notices.firstWhere((n) => n.id == 'n_002').isRead, true);
    });

    test('Merging API and local states correctly', () async {
      await sharedPreferences.setString(
        'notices_read_status_map',
        jsonEncode({'n_001': true}),
      );

      final notices = await repository.getNotices();
      expect(notices.firstWhere((n) => n.id == 'n_001').isRead, true);
      expect(notices.firstWhere((n) => n.id == 'n_002').isRead, true);
    });

    test('Failed save rollback does not persist changes', () async {
      debugController.failNextSaveOnce = true;

      expect(
        () => repository.markAsRead('n_001'),
        throwsA(isA<ServerException>()),
      );

      final storedMap = sharedPreferences.getString('notices_read_status_map');
      expect(storedMap, isNull);

      final notices = await repository.getNotices();
      expect(notices.firstWhere((n) => n.id == 'n_001').isRead, false);
    });

    test(
      'New notices without stored read status use API initial is_read value',
      () async {
        await sharedPreferences.setString(
          'notices_read_status_map',
          jsonEncode({'n_002': false}),
        );

        final notices = await repository.getNotices();
        expect(notices.firstWhere((n) => n.id == 'n_001').isRead, false);
        expect(notices.firstWhere((n) => n.id == 'n_002').isRead, false);
      },
    );

    test(
      'Corrupted local storage is handled gracefully without crashing',
      () async {
        await sharedPreferences.setString(
          'notices_read_status_map',
          'invalid_corrupted_json{{{',
        );

        final notices = await repository.getNotices();
        expect(notices.length, 2);
        expect(notices.firstWhere((n) => n.id == 'n_001').isRead, false);
        expect(sharedPreferences.getString('notices_read_status_map'), isNull);
      },
    );
  });

  group('Debug Controller & Error Handling', () {
    test(
      'failNextLoadOnce fails load exactly once, then succeeds on retry',
      () async {
        debugController.failNextLoadOnce = true;

        expect(() => repository.getNotices(), throwsA(isA<ServerException>()));

        final notices = await repository.getNotices();
        expect(notices.length, 2);
      },
    );

    test(
      'failNextSaveOnce fails markAsRead exactly once, then succeeds on retry',
      () async {
        debugController.failNextSaveOnce = true;

        expect(
          () => repository.markAsRead('n_001'),
          throwsA(isA<ServerException>()),
        );

        final updatedNotice = await repository.markAsRead('n_001');
        expect(updatedNotice.isRead, true);
      },
    );

    test('simulateEmptyResponse returns empty notices list', () async {
      debugController.simulateEmptyResponse = true;

      final notices = await repository.getNotices();
      expect(notices, isEmpty);
    });
  });
}
