import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../state/notices_ui_state.dart';

part 'notices_controller.g.dart';

@riverpod
class NoticesController extends _$NoticesController {
  @override
  FutureOr<NoticesUiState> build() async {
    final repository = ref.watch(noticeRepositoryProvider);
    final notices = await repository.getNotices();
    return NoticesUiState(notices: notices);
  }

  void setFilter(NoticeFilter filter) {
    final currentState = state.asData?.value;
    if (currentState == null) return;

    if (filter == NoticeFilter.all) {
      state = AsyncValue.data(
        currentState.copyWith(
          mainFilter: NoticeFilter.all,
          categoryFilter: null,
        ),
      );
    } else if (filter == NoticeFilter.unread) {
      final newMain = currentState.mainFilter == NoticeFilter.unread
          ? NoticeFilter.all
          : NoticeFilter.unread;
      state = AsyncValue.data(currentState.copyWith(mainFilter: newMain));
    } else {
      final newCategory = currentState.categoryFilter == filter ? null : filter;
      state = AsyncValue.data(
        currentState.copyWith(categoryFilter: newCategory),
      );
    }
  }

  Future<void> toggleExpand(String noticeId) async {
    final currentState = state.asData?.value;
    if (currentState == null) return;

    final isCurrentlyExpanded = currentState.expandedNoticeId == noticeId;
    if (isCurrentlyExpanded) {
      state = AsyncValue.data(currentState.copyWith(expandedNoticeId: null));
      return;
    }

    state = AsyncValue.data(currentState.copyWith(expandedNoticeId: noticeId));

    final noticeIndex = currentState.notices.indexWhere(
      (n) => n.id == noticeId,
    );
    if (noticeIndex != -1) {
      final notice = currentState.notices[noticeIndex];
      if (!notice.isRead && !currentState.pendingSaveIds.contains(noticeId)) {
        await markAsRead(noticeId);
      }
    }
  }

  Future<void> markAsRead(String noticeId) async {
    final currentState = state.asData?.value;
    if (currentState == null) return;

    if (currentState.pendingSaveIds.contains(noticeId)) return;

    final noticeIndex = currentState.notices.indexWhere(
      (n) => n.id == noticeId,
    );
    if (noticeIndex == -1) return;
    final notice = currentState.notices[noticeIndex];
    if (notice.isRead && !currentState.failedSaveIds.contains(noticeId)) {
      return;
    }

    final previousNotice = notice;
    final updatedNotices = List<Notice>.from(currentState.notices);
    updatedNotices[noticeIndex] = previousNotice.copyWith(isRead: true);

    final updatedPending = Set<String>.from(currentState.pendingSaveIds)
      ..add(noticeId);
    final updatedFailed = Set<String>.from(currentState.failedSaveIds)
      ..remove(noticeId);
    final updatedPreviousStates = Map<String, Notice>.from(
      currentState.previousNoticeStates,
    )..[noticeId] = previousNotice;

    state = AsyncValue.data(
      currentState.copyWith(
        notices: updatedNotices,
        pendingSaveIds: updatedPending,
        failedSaveIds: updatedFailed,
        previousNoticeStates: updatedPreviousStates,
        snackbarMessage: null,
        retryNoticeId: null,
      ),
    );

    try {
      final repository = ref.read(noticeRepositoryProvider);
      final serverNotice = await repository.markAsRead(noticeId);

      final latestState = state.asData?.value;
      if (latestState == null) return;

      final finalNotices = latestState.notices.map((n) {
        return n.id == noticeId ? serverNotice : n;
      }).toList();

      final finalPending = Set<String>.from(latestState.pendingSaveIds)
        ..remove(noticeId);
      final finalPreviousStates = Map<String, Notice>.from(
        latestState.previousNoticeStates,
      )..remove(noticeId);

      state = AsyncValue.data(
        latestState.copyWith(
          notices: finalNotices,
          pendingSaveIds: finalPending,
          previousNoticeStates: finalPreviousStates,
        ),
      );
    } catch (e) {
      final latestState = state.asData?.value;
      if (latestState == null) return;

      final rolledBackNotices = latestState.notices.map((n) {
        if (n.id == noticeId) {
          return latestState.previousNoticeStates[noticeId] ?? previousNotice;
        }
        return n;
      }).toList();

      final finalPending = Set<String>.from(latestState.pendingSaveIds)
        ..remove(noticeId);
      final finalFailed = Set<String>.from(latestState.failedSaveIds)
        ..add(noticeId);
      final finalPreviousStates = Map<String, Notice>.from(
        latestState.previousNoticeStates,
      )..remove(noticeId);

      state = AsyncValue.data(
        latestState.copyWith(
          notices: rolledBackNotices,
          pendingSaveIds: finalPending,
          failedSaveIds: finalFailed,
          previousNoticeStates: finalPreviousStates,
          snackbarMessage: "couldnt_mark_as_read",
          retryNoticeId: noticeId,
          isMarkingAllReadFailed: false,
        ),
      );
    }
  }

  Future<void> retryMarkAsRead(String noticeId) async {
    final currentState = state.asData?.value;
    if (currentState == null) return;
    state = AsyncValue.data(
      currentState.copyWith(snackbarMessage: null, retryNoticeId: null),
    );
    await markAsRead(noticeId);
  }

  Future<void> markAllAsRead() async {
    final currentState = state.asData?.value;
    if (currentState == null ||
        currentState.isMarkingAllRead ||
        currentState.unreadCount == 0) {
      return;
    }

    final previousNotices = List<Notice>.from(currentState.notices);
    final optimisticNotices = previousNotices
        .map((n) => n.copyWith(isRead: true))
        .toList();

    state = AsyncValue.data(
      currentState.copyWith(
        notices: optimisticNotices,
        isMarkingAllRead: true,
        previousNoticesBeforeMarkAll: previousNotices,
        isMarkingAllReadFailed: false,
        snackbarMessage: null,
        retryNoticeId: null,
        pendingSaveIds: {},
        failedSaveIds: {},
        previousNoticeStates: {},
      ),
    );

    try {
      final repository = ref.read(noticeRepositoryProvider);
      await repository.markAllAsRead();

      final latestState = state.asData?.value;
      if (latestState == null) return;

      state = AsyncValue.data(
        latestState.copyWith(
          isMarkingAllRead: false,
          previousNoticesBeforeMarkAll: null,
        ),
      );
    } catch (e) {
      final latestState = state.asData?.value;
      if (latestState == null) return;

      final rolledBackNotices =
          latestState.previousNoticesBeforeMarkAll ?? previousNotices;

      state = AsyncValue.data(
        latestState.copyWith(
          notices: rolledBackNotices,
          isMarkingAllRead: false,
          previousNoticesBeforeMarkAll: null,
          isMarkingAllReadFailed: true,
          snackbarMessage: "couldnt_mark_as_read",
          retryNoticeId: null,
        ),
      );
    }
  }

  Future<void> refreshNotices() async {
    final currentState = state.asData?.value;
    try {
      final repository = ref.read(noticeRepositoryProvider);
      final freshNotices = await repository.getNotices();

      if (currentState != null) {
        final mergedNotices = freshNotices.map((fresh) {
          if (currentState.pendingSaveIds.contains(fresh.id) ||
              currentState.failedSaveIds.contains(fresh.id) ||
              currentState.previousNoticeStates.containsKey(fresh.id)) {
            final localNotice = currentState.notices.firstWhere(
              (n) => n.id == fresh.id,
              orElse: () => fresh,
            );
            return fresh.copyWith(isRead: localNotice.isRead);
          }
          if (currentState.isMarkingAllRead) {
            return fresh.copyWith(isRead: true);
          }
          return fresh;
        }).toList();

        state = AsyncValue.data(currentState.copyWith(notices: mergedNotices));
      } else {
        state = AsyncValue.data(NoticesUiState(notices: freshNotices));
      }
    } catch (e, st) {
      if (currentState == null) {
        state = AsyncValue.error(e, st);
      }
    }
  }

  void clearSnackbarMessage() {
    final currentState = state.asData?.value;
    if (currentState == null) return;
    if (currentState.snackbarMessage != null ||
        currentState.retryNoticeId != null ||
        currentState.isMarkingAllReadFailed) {
      state = AsyncValue.data(
        currentState.copyWith(
          snackbarMessage: null,
          retryNoticeId: null,
          isMarkingAllReadFailed: false,
        ),
      );
    }
  }
}
