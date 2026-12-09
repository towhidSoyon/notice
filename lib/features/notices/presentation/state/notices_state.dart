import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/notice.dart';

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

class NoticesState {
  final AsyncValue<List<Notice>> noticesValue;
  final NoticeFilter filter;
  final String? expandedNoticeId;
  final bool isMarkingAllRead;

  const NoticesState({
    required this.noticesValue,
    this.filter = NoticeFilter.all,
    this.expandedNoticeId,
    this.isMarkingAllRead = false,
  });

  NoticesState copyWith({
    AsyncValue<List<Notice>>? noticesValue,
    NoticeFilter? filter,
    String? expandedNoticeId,
    bool clearExpanded = false,
    bool? isMarkingAllRead,
  }) {
    return NoticesState(
      noticesValue: noticesValue ?? this.noticesValue,
      filter: filter ?? this.filter,
      expandedNoticeId: clearExpanded
          ? null
          : (expandedNoticeId ?? this.expandedNoticeId),
      isMarkingAllRead: isMarkingAllRead ?? this.isMarkingAllRead,
    );
  }

  List<Notice> get allNotices =>
      noticesValue.asData?.value ?? noticesValue.value ?? [];

  int get unreadCount => allNotices.where((n) => !n.isRead).length;

  List<Notice> get filteredNotices {
    final list = allNotices;
    switch (filter) {
      case NoticeFilter.all:
        return list;
      case NoticeFilter.unread:
        return list.where((n) => !n.isRead).toList();
      case NoticeFilter.exams:
        return list.where((n) => n.category.toLowerCase() == 'exams').toList();
      case NoticeFilter.classes:
        return list
            .where((n) => n.category.toLowerCase() == 'classes')
            .toList();
      case NoticeFilter.general:
        return list
            .where((n) => n.category.toLowerCase() == 'general')
            .toList();
    }
  }
}
