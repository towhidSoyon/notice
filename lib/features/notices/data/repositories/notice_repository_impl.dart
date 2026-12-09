import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/notice.dart';
import '../../domain/exceptions/notice_exceptions.dart';
import '../../domain/repositories/notice_repository.dart';
import '../models/notice_model.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  final Dio dio;
  final SharedPreferences sharedPreferences;

  static const String _readStatusStorageKey = 'notices_read_status_map';

  const NoticeRepositoryImpl({
    required this.dio,
    required this.sharedPreferences,
  });

  Map<String, bool> _loadLocalReadStatuses() {
    try {
      final jsonString = sharedPreferences.getString(_readStatusStorageKey);
      if (jsonString == null || jsonString.isEmpty) {
        return {};
      }
      final decoded = jsonDecode(jsonString);
      if (decoded is Map<String, dynamic>) {
        return decoded.map((key, value) => MapEntry(key, value == true));
      } else if (decoded is Map) {
        return decoded.map(
          (key, value) => MapEntry(key.toString(), value == true),
        );
      }
    } catch (_) {
      // Handle missing or corrupted local data gracefully by clearing corrupted data
      try {
        sharedPreferences.remove(_readStatusStorageKey);
      } catch (_) {}
    }
    return {};
  }

  Future<void> _saveLocalReadStatuses(Map<String, bool> statuses) async {
    try {
      final jsonString = jsonEncode(statuses);
      await sharedPreferences.setString(_readStatusStorageKey, jsonString);
    } catch (_) {}
  }

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    try {
      final response = await dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );

      final data = response.data;
      if (data == null || !data.containsKey('notices')) {
        throw const ServerException('Invalid response format');
      }

      final noticesJson = data['notices'] as List<dynamic>;
      final apiNotices = noticesJson
          .map(
            (json) =>
                NoticeModel.fromJson(json as Map<String, dynamic>).toDomain(),
          )
          .toList();

      final localStatuses = _loadLocalReadStatuses();

      final mergedNotices = apiNotices.map((notice) {
        if (localStatuses.containsKey(notice.id)) {
          return notice.copyWith(isRead: localStatuses[notice.id]!);
        }
        // New notices without stored read status use API's initial is_read value
        return notice;
      }).toList();

      if (unreadOnly) {
        return mergedNotices.where((n) => !n.isRead).toList();
      }

      return mergedNotices;
    } on DioException catch (e) {
      throw _mapDioExceptionToNoticeException(e);
    } catch (e) {
      if (e is NoticeException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<Notice> markAsRead(String id) async {
    try {
      final response = await dio.post<Map<String, dynamic>>(
        '/notices/$id/read',
      );
      final data = response.data;
      if (data == null || !data.containsKey('id')) {
        throw const ServerException('Invalid response format');
      }

      // Update local storage only after successful API save
      final localStatuses = _loadLocalReadStatuses();
      localStatuses[id] = true;
      await _saveLocalReadStatuses(localStatuses);

      final notices = await getNotices();
      final updatedNotice = notices.firstWhere(
        (n) => n.id == id,
        orElse: () => throw const NoticeNotFoundException(),
      );
      return updatedNotice;
    } on DioException catch (e) {
      throw _mapDioExceptionToNoticeException(e);
    } catch (e) {
      if (e is NoticeException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final response = await dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      final data = response.data;
      if (data == null || !data.containsKey('updated')) {
        throw const ServerException('Invalid response format');
      }

      // Update local storage for all fetched notices after successful save
      final allNotices = await getNotices();
      final localStatuses = _loadLocalReadStatuses();
      for (final notice in allNotices) {
        localStatuses[notice.id] = true;
      }
      await _saveLocalReadStatuses(localStatuses);

      return data['updated'] as int;
    } on DioException catch (e) {
      throw _mapDioExceptionToNoticeException(e);
    } catch (e) {
      if (e is NoticeException) rethrow;
      throw ServerException(e.toString());
    }
  }

  NoticeException _mapDioExceptionToNoticeException(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return const NetworkException();
    }

    final statusCode = e.response?.statusCode;
    if (statusCode == 404) {
      return const NoticeNotFoundException();
    }

    return ServerException(e.message ?? 'Server error occurred.');
  }
}
