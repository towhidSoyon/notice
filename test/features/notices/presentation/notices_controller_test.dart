import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notices/features/notices/domain/entities/notice.dart';
import 'package:notices/features/notices/domain/repositories/notice_repository.dart';
import 'package:notices/features/notices/presentation/providers/notices_controller.dart';

class MockableNoticeRepository implements NoticeRepository {
  List<Notice> notices;
  bool failNextMarkAsRead = false;
  bool failNextMarkAllAsRead = false;
  int markAsReadCallCount = 0;
  int markAllAsReadCallCount = 0;

  MockableNoticeRepository({required this.notices});

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    if (unreadOnly) {
      return notices.where((n) => !n.isRead).toList();
    }
    return notices;
  }

  @override
  Future<Notice> markAsRead(String id) async {
    markAsReadCallCount++;
    if (failNextMarkAsRead) {
      throw Exception('Network error');
    }
    final index = notices.indexWhere((n) => n.id == id);
    if (index != -1) {
      notices[index] = notices[index].copyWith(isRead: true);
      return notices[index];
    }
    throw Exception('Notice not found');
  }

  @override
  Future<int> markAllAsRead() async {
    markAllAsReadCallCount++;
    if (failNextMarkAllAsRead) {
      throw Exception('Network error');
    }
    int count = 0;
    for (var i = 0; i < notices.length; i++) {
      if (!notices[i].isRead) {
        notices[i] = notices[i].copyWith(isRead: true);
        count++;
      }
    }
    return count;
  }
}

void main() {
  group('NoticesController Optimistic Updates & Rollbacks', () {
    late MockableNoticeRepository repository;
    late ProviderContainer container;

    setUp(() {
      repository = MockableNoticeRepository(
        notices: [
          Notice(
            id: 'n1',
            category: 'classes',
            titleEn: 'Notice 1',
            titleBn: 'নোটিশ ১',
            bodyEn: 'Body 1',
            bodyBn: 'বডি ১',
            publishedAt: DateTime.parse('2025-05-10T09:00:00Z'),
            isRead: false,
          ),
          Notice(
            id: 'n2',
            category: 'exams',
            titleEn: 'Notice 2',
            titleBn: 'নোটিশ ২',
            bodyEn: 'Body 2',
            bodyBn: 'বডি ২',
            publishedAt: DateTime.parse('2025-05-09T09:00:00Z'),
            isRead: false,
          ),
        ],
      );

      container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test(
      'Successful individual mark-as-read updates state and unread count',
      () async {
        final controller = container.read(noticesControllerProvider.notifier);
        await container.read(noticesControllerProvider.future);

        expect(container.read(noticesControllerProvider).value!.unreadCount, 2);

        await controller.markAsRead('n1');

        final state = container.read(noticesControllerProvider).value!;
        expect(state.notices.firstWhere((n) => n.id == 'n1').isRead, true);
        expect(state.unreadCount, 1);
        expect(repository.markAsReadCallCount, 1);
      },
    );

    test(
      'Failed individual mark-as-read rolls back state and shows snackbar message',
      () async {
        repository.failNextMarkAsRead = true;
        final controller = container.read(noticesControllerProvider.notifier);
        await container.read(noticesControllerProvider.future);

        expect(container.read(noticesControllerProvider).value!.unreadCount, 2);

        await controller.markAsRead('n1');

        final state = container.read(noticesControllerProvider).value!;
        expect(state.notices.firstWhere((n) => n.id == 'n1').isRead, false);
        expect(state.unreadCount, 2);
        expect(state.snackbarMessage, "couldnt_mark_as_read");
        expect(state.retryNoticeId, 'n1');
      },
    );

    test('Retry success after failure marks notice as read', () async {
      repository.failNextMarkAsRead = true;
      final controller = container.read(noticesControllerProvider.notifier);
      await container.read(noticesControllerProvider.future);

      await controller.markAsRead('n1');
      expect(
        container
            .read(noticesControllerProvider)
            .value!
            .notices
            .firstWhere((n) => n.id == 'n1')
            .isRead,
        false,
      );

      repository.failNextMarkAsRead = false;
      await controller.retryMarkAsRead('n1');

      final state = container.read(noticesControllerProvider).value!;
      expect(state.notices.firstWhere((n) => n.id == 'n1').isRead, true);
      expect(state.unreadCount, 1);
      expect(state.snackbarMessage, isNull);
    });

    test(
      'Retry failure rolls back again and provides retry opportunity',
      () async {
        repository.failNextMarkAsRead = true;
        final controller = container.read(noticesControllerProvider.notifier);
        await container.read(noticesControllerProvider.future);

        await controller.markAsRead('n1');
        expect(stateUnread(container), 2);

        await controller.retryMarkAsRead('n1');

        final state = container.read(noticesControllerProvider).value!;
        expect(state.notices.firstWhere((n) => n.id == 'n1').isRead, false);
        expect(state.snackbarMessage, "couldnt_mark_as_read");
        expect(state.retryNoticeId, 'n1');
      },
    );

    test(
      'Successful mark-all-read marks all notices as read and unread count to zero',
      () async {
        final controller = container.read(noticesControllerProvider.notifier);
        await container.read(noticesControllerProvider.future);

        expect(container.read(noticesControllerProvider).value!.unreadCount, 2);

        await controller.markAllAsRead();

        final state = container.read(noticesControllerProvider).value!;
        expect(state.unreadCount, 0);
        expect(state.notices.every((n) => n.isRead), true);
        expect(repository.markAllAsReadCallCount, 1);
      },
    );

    test('Failed mark-all-read rolls back exact previous statuses', () async {
      repository.failNextMarkAllAsRead = true;
      final controller = container.read(noticesControllerProvider.notifier);
      await container.read(noticesControllerProvider.future);

      expect(container.read(noticesControllerProvider).value!.unreadCount, 2);

      await controller.markAllAsRead();

      final state = container.read(noticesControllerProvider).value!;
      expect(state.unreadCount, 2);
      expect(state.notices.every((n) => !n.isRead), true);
      expect(state.isMarkingAllReadFailed, true);
      expect(state.snackbarMessage, "couldnt_mark_as_read");
    });

    test(
      'Double-tap / concurrent protection prevents duplicate requests',
      () async {
        final controller = container.read(noticesControllerProvider.notifier);
        await container.read(noticesControllerProvider.future);

        final future1 = controller.markAsRead('n1');
        final future2 = controller.markAsRead('n1');

        await Future.wait([future1, future2]);

        expect(repository.markAsReadCallCount, 1);
      },
    );

    test(
      'Unread count consistency is maintained across state changes',
      () async {
        final controller = container.read(noticesControllerProvider.notifier);
        await container.read(noticesControllerProvider.future);

        expect(container.read(noticesControllerProvider).value!.unreadCount, 2);

        await controller.markAsRead('n1');
        expect(container.read(noticesControllerProvider).value!.unreadCount, 1);

        await controller.markAllAsRead();
        expect(container.read(noticesControllerProvider).value!.unreadCount, 0);
      },
    );
  });
}

int stateUnread(ProviderContainer container) {
  return container.read(noticesControllerProvider).value!.unreadCount;
}
