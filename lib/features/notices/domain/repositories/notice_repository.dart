import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../entities/notice.dart';

abstract class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});
  Future<Notice> markAsRead(String id);
  Future<int> markAllAsRead();
}

final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  throw UnimplementedError('noticeRepositoryProvider must be overridden');
});
