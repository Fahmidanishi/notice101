import 'package:dio/dio.dart';
import 'package:notice101/core/providers/core_providers.dart';
import 'package:notice101/features/notices/data/mock_notices_adapter.dart';
import 'package:notice101/features/notices/data/notices_repository_impl.dart';
import 'package:notice101/features/notices/domain/notices_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_providers.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'));
  dio.httpClientAdapter = MockNoticesAdapter(ref.watch(debugSwitchProvider));
  return dio;
}

@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) => NoticesRepositoryImpl(
  ref.watch(dioProvider),
  ref.watch(sharedPrefsProvider),
);
