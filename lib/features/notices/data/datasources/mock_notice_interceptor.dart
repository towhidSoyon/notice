import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'mock_api_debug_controller.dart';

class MockNoticeInterceptor extends Interceptor {
  final MockApiDebugController debugController;
  final AssetBundle? assetBundle;
  final String? initialJsonOverride;

  List<Map<String, dynamic>>? _inMemoryNotices;

  MockNoticeInterceptor({
    required this.debugController,
    this.assetBundle,
    this.initialJsonOverride,
  });

  Future<void> _ensureNoticesLoaded() async {
    if (_inMemoryNotices != null) return;

    String jsonString;
    if (initialJsonOverride != null) {
      jsonString = initialJsonOverride!;
    } else {
      final bundle = assetBundle ?? rootBundle;
      jsonString = await bundle.loadString('assets/data/notices.json');
    }

    final List<dynamic> decoded = jsonDecode(jsonString) as List<dynamic>;
    _inMemoryNotices = decoded
        .map((e) => Map<String, dynamic>.from(e as Map<String, dynamic>))
        .toList();
  }

  void setInMemoryNotices(List<Map<String, dynamic>> notices) {
    _inMemoryNotices = notices
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  List<Map<String, dynamic>> get currentNotices => _inMemoryNotices ?? const [];

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final path = options.path;

    if (path.startsWith('/notices') || path == 'notices') {
      await Future.delayed(debugController.delayMode.duration);

      // GET /notices or GET /notices?filter=unread
      if (options.method == 'GET' &&
          (path == '/notices' || path == '/notices/')) {
        if (debugController.failNextLoadOnce) {
          debugController.failNextLoadOnce = false;
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response(
                requestOptions: options,
                statusCode: 500,
                data: {'error': 'Simulated load failure'},
              ),
            ),
          );
        }

        if (debugController.simulateEmptyResponse) {
          return handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 200,
              data: {
                'server_time': DateTime.now().toIso8601String(),
                'notices': <Map<String, dynamic>>[],
              },
            ),
          );
        }

        await _ensureNoticesLoaded();

        final filter = options.queryParameters['filter'];
        final unreadOnly = filter == 'unread';

        final filtered = unreadOnly
            ? _inMemoryNotices!.where((n) => n['is_read'] == false).toList()
            : _inMemoryNotices!;

        return handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {
              'server_time': DateTime.now().toIso8601String(),
              'notices': filtered
                  .map((e) => Map<String, dynamic>.from(e))
                  .toList(),
            },
          ),
        );
      }

      // POST /notices/{id}/read
      if (options.method == 'POST' &&
          path.endsWith('/read') &&
          !path.contains('read-all')) {
        if (debugController.failNextSaveOnce) {
          debugController.failNextSaveOnce = false;
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response(
                requestOptions: options,
                statusCode: 500,
                data: {'error': 'Simulated save failure'},
              ),
            ),
          );
        }

        await _ensureNoticesLoaded();

        final segments = path.split('/');
        // e.g. ["", "notices", "n_001", "read"]
        final id = segments.length >= 3 ? segments[segments.length - 2] : '';

        final noticeIndex = _inMemoryNotices!.indexWhere((n) => n['id'] == id);
        if (noticeIndex == -1) {
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response(
                requestOptions: options,
                statusCode: 404,
                data: {'error': 'Notice not found'},
              ),
            ),
          );
        }

        _inMemoryNotices![noticeIndex]['is_read'] = true;

        return handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'id': id, 'is_read': true},
          ),
        );
      }

      // POST /notices/read-all
      if (options.method == 'POST' &&
          (path.endsWith('/read-all') || path.endsWith('/read-all/'))) {
        if (debugController.failNextSaveOnce) {
          debugController.failNextSaveOnce = false;
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response(
                requestOptions: options,
                statusCode: 500,
                data: {'error': 'Simulated save failure'},
              ),
            ),
          );
        }

        await _ensureNoticesLoaded();

        int updatedCount = 0;
        for (var i = 0; i < _inMemoryNotices!.length; i++) {
          if (_inMemoryNotices![i]['is_read'] == false) {
            _inMemoryNotices![i]['is_read'] = true;
            updatedCount++;
          }
        }

        return handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: {'updated': updatedCount},
          ),
        );
      }
    }

    super.onRequest(options, handler);
  }
}
