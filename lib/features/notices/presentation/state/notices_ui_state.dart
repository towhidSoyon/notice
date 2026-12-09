import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/notice.dart';

part 'notices_ui_state.freezed.dart';

enum NoticeFilter {
  all,
  unread,
  exams,
  classes,
  general;

  String get labelKey {
    switch (this) {
      case NoticeFilter.all:
        return 'filter_all';
      case NoticeFilter.unread:
        return 'filter_unread';
      case NoticeFilter.exams:
        return 'filter_exams';
      case NoticeFilter.classes:
        return 'filter_classes';
      case NoticeFilter.general:
        return 'filter_general';
    }
  }
}

@freezed
abstract class NoticesUiState with _$NoticesUiState {
  const NoticesUiState._();

  const factory NoticesUiState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter mainFilter,
    NoticeFilter? categoryFilter,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> pendingSaveIds,
    @Default(<String, Notice>{}) Map<String, Notice> previousNoticeStates,
    @Default(<String>{}) Set<String> failedSaveIds,
    @Default(false) bool isMarkingAllRead,
    List<Notice>? previousNoticesBeforeMarkAll,
    @Default(false) bool isMarkingAllReadFailed,
    String? snackbarMessage,
    String? retryNoticeId,
  }) = _NoticesUiState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  NoticeFilter get filter {
    if (categoryFilter != null) return categoryFilter!;
    return mainFilter;
  }

  List<Notice> get filteredNotices {
    var result = notices;
    if (mainFilter == NoticeFilter.unread) {
      result = result.where((n) => !n.isRead).toList();
    }
    if (categoryFilter != null) {
      final cat = categoryFilter!.name.toLowerCase();
      result = result.where((n) => n.category.toLowerCase() == cat).toList();
    }
    return result;
  }
}
