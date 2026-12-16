import 'package:notice101/features/notices/domain/notice.dart';

abstract interface class NoticesRepository {
  Future<List<Notice>> fetchNotices();

  Future<void> markRead(String id);

  Future<void> markAllRead(Iterable<String> ids);
}
