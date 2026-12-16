import 'package:dio/dio.dart';
import 'package:notice101/features/notices/domain/notice.dart';
import 'package:notice101/features/notices/domain/notices_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl(this._dio, this._prefs);

  final Dio _dio;
  final SharedPreferences _prefs;
  static const _key = 'read_notice_ids';

  Set<String> get _localRead =>
      (_prefs.getStringList(_key) ?? const []).toSet();

  Future<void> _saveLocal(Iterable<String> ids) =>
      _prefs.setStringList(_key, {..._localRead, ...ids}.toList());

  @override
  Future<List<Notice>> fetchNotices() async {
    final res = await _dio.get<Map<String, dynamic>>('/notices');
    final localRead = _localRead;

    final list =
        (res.data!['notices'] as List)
            .map((e) => _fromJson(e as Map<String, dynamic>, localRead))
            .toList()
          ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));

    return list;
  }

  @override
  Future<void> markRead(String id) async {
    await _dio.post<void>('/notices/$id/read');
    await _saveLocal([id]);
  }

  @override
  Future<void> markAllRead(Iterable<String> ids) async {
    await _dio.post<void>('/notices/read-all');
    await _saveLocal(ids);
  }

  Notice _fromJson(Map<String, dynamic> j, Set<String> localRead) => Notice(
    id: j['id'] as String,
    category:
        NoticeCategory.values.asNameMap()[j['category']] ??
        NoticeCategory.general,
    titleEn: j['title_en'] as String,
    titleBn: j['title_bn'] as String,
    bodyEn: j['body_en'] as String,
    bodyBn: j['body_bn'] as String,
    publishedAt: DateTime.parse(j['published_at'] as String),
    isRead: (j['is_read'] as bool) || localRead.contains(j['id']),
  );
}
