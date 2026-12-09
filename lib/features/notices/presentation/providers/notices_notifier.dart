import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/notice_repository.dart';
import '../state/notices_state.dart';

class NoticesNotifier extends Notifier<NoticesState> {
  @override
  NoticesState build() {
    Future.microtask(() => loadNotices());
    return const NoticesState(noticesValue: AsyncValue.loading());
  }

  Future<void> loadNotices() async {
    state = state.copyWith(noticesValue: const AsyncValue.loading());
    try {
      final repository = ref.read(noticeRepositoryProvider);
      final list = await repository.getNotices();
      state = state.copyWith(noticesValue: AsyncValue.data(list));
    } catch (error, stackTrace) {
      state = state.copyWith(noticesValue: AsyncValue.error(error, stackTrace));
    }
  }

  void setFilter(NoticeFilter filter) {
    state = state.copyWith(filter: filter);
  }

  Future<void> toggleExpand(String noticeId) async {
    final currentExpanded = state.expandedNoticeId;
    if (currentExpanded == noticeId) {
      state = state.copyWith(clearExpanded: true);
    } else {
      state = state.copyWith(expandedNoticeId: noticeId);
      final list = state.allNotices;
      final index = list.indexWhere((n) => n.id == noticeId);
      if (index != -1 && !list[index].isRead) {
        await markAsRead(noticeId);
      }
    }
  }

  Future<void> markAsRead(String noticeId) async {
    try {
      final repository = ref.read(noticeRepositoryProvider);
      final updatedNotice = await repository.markAsRead(noticeId);
      final currentList = state.allNotices;
      final updatedList = currentList.map((n) {
        return n.id == noticeId ? updatedNotice : n;
      }).toList();
      state = state.copyWith(noticesValue: AsyncValue.data(updatedList));
    } catch (e) {
      loadNotices();
    }
  }

  Future<void> markAllAsRead() async {
    if (state.unreadCount == 0) return;
    state = state.copyWith(isMarkingAllRead: true);
    try {
      final repository = ref.read(noticeRepositoryProvider);
      await repository.markAllAsRead();
      final currentList = state.allNotices;
      final updatedList = currentList
          .map((n) => n.copyWith(isRead: true))
          .toList();
      state = state.copyWith(
        noticesValue: AsyncValue.data(updatedList),
        isMarkingAllRead: false,
      );
    } catch (e) {
      state = state.copyWith(isMarkingAllRead: false);
      loadNotices();
    }
  }
}

final noticesNotifierProvider = NotifierProvider<NoticesNotifier, NoticesState>(
  NoticesNotifier.new,
);
