import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:notice101/core/config/app_config.dart';
import 'package:notice101/core/debug/debug_switch.dart';

class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter(this._debug);

  final DebugSwitch _debug;
  List<Map<String, dynamic>>? _items;

  static final _readOne = RegExp(r'^/notices/([^/]+)/read$');

  Future<List<Map<String, dynamic>>> _db() async {
    if (_items != null) return _items!;

    final raw = await rootBundle.loadString('assets/mock/notices.json');
    final list = (jsonDecode(raw) as Map<String, dynamic>)['notices'] as List;

    return _items = [for (final e in list) Map<String, dynamic>.from(e as Map)];
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method == 'GET';

    await Future<void>.delayed(
      isGet ? AppConfig.loadDelay : AppConfig.saveDelay,
    );

    final db = await _db();
    final path = options.path;

    if (isGet && path == '/notices') {
      if (_debug.takeLoadFailure()) throw _networkError(options);

      final now = DateTime.now();
      final onlyUnread = options.queryParameters['filter'] == 'unread';

      final items = onlyUnread ? db.where((e) => e['is_read'] == false) : db;

      return _json({
        'server_time': now.toIso8601String(),
        'notices': [
          for (final e in items)
            {
              ...e,
              'published_at': now
                  .subtract(Duration(minutes: e['minutes_ago'] as int))
                  .toIso8601String(),
            },
        ],
      });
    }

    if (options.method == 'POST') {
      if (_debug.takeSaveFailure()) throw _networkError(options);

      if (path == '/notices/read-all') {
        var updated = 0;

        for (final e in db) {
          if (e['is_read'] == false) {
            e['is_read'] = true;
            updated++;
          }
        }

        return _json({'updated': updated});
      }

      final id = _readOne.firstMatch(path)?.group(1);
      final item = db.where((e) => e['id'] == id).firstOrNull;

      if (item != null) {
        item['is_read'] = true;
        return _json({'id': id, 'is_read': true});
      }
    }

    return _json({'error': 'not_found'}, 404);
  }

  ResponseBody _json(Object body, [int status = 200]) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  DioException _networkError(RequestOptions o) => DioException(
    requestOptions: o,
    type: DioExceptionType.connectionError,
    message: 'Simulated network failure',
  );

  @override
  void close({bool force = false}) {}
}
