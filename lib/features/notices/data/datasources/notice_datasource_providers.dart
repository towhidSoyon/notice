import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/storage/shared_prefs_provider.dart';
import '../../domain/repositories/notice_repository.dart';
import '../repositories/notice_repository_impl.dart';
import 'mock_api_debug_controller.dart';
import 'mock_notice_interceptor.dart';

part 'notice_datasource_providers.g.dart';

@riverpod
MockApiDebugController mockApiDebugController(Ref ref) {
  return MockApiDebugController(
    onUpdate: () {
      ref.notifyListeners();
    },
  );
}

final mockNoticeInterceptorProvider = Provider<MockNoticeInterceptor>((ref) {
  final debugController = ref.watch(mockApiDebugControllerProvider);
  return MockNoticeInterceptor(debugController: debugController);
});

final dioProvider = Provider<Dio>((ref) {
  final interceptor = ref.watch(mockNoticeInterceptorProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.notice101.local',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  dio.interceptors.add(interceptor);
  return dio;
});

final noticeRepositoryImplProvider = Provider<NoticeRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final sharedPreferences = ref.watch(sharedPreferencesProvider);
  return NoticeRepositoryImpl(dio: dio, sharedPreferences: sharedPreferences);
});
