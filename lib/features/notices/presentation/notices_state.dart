import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice101/features/notices/domain/notice.dart';

part 'notices_state.freezed.dart';

enum NoticeFilter { all, unread, exams, classes, general }

/// Remembers what failed so the snackbar Retry can redo it.
/// No ==, so every new failure counts as a new event.
class SaveFailure {
  const SaveFailure({required this.ids, this.isAll = false});

  final List<String> ids;
  final bool isAll;
}

@freezed
abstract class NoticesState with _$NoticesState {
  const factory NoticesState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter filter,
    String? expandedId,
    @Default(<String>{}) Set<String> pendingIds,
    @Default(false) bool markingAll,
    SaveFailure? failure,
  }) = _NoticesState;

  const NoticesState._();

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get visible => notices.where(_matches).toList();

  bool _matches(Notice n) => switch (filter) {
    NoticeFilter.all => true,
    NoticeFilter.unread => !n.isRead || n.id == expandedId,
    NoticeFilter.exams => n.category == NoticeCategory.exams,
    NoticeFilter.classes => n.category == NoticeCategory.classes,
    NoticeFilter.general => n.category == NoticeCategory.general,
  };
}
