import 'package:notice101/features/notices/data/notices_providers.dart';
import 'package:notice101/features/notices/domain/notice.dart';
import 'package:notice101/features/notices/domain/notices_repository.dart';
import 'package:notice101/features/notices/presentation/notices_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.g.dart';

List<Notice> _setRead(List<Notice> list, Set<String> ids, bool read) => [
  for (final n in list) ids.contains(n.id) ? n.copyWith(isRead: read) : n,
];

@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  NoticesRepository get _repo => ref.read(noticesRepositoryProvider);

  @override
  Future<NoticesState> build() async =>
      NoticesState(notices: await _repo.fetchNotices());

  void _update(NoticesState Function(NoticesState) fn) {
    final s = state.value;
    if (s != null) state = AsyncData(fn(s));
  }

  void setFilter(NoticeFilter f) =>
      _update((s) => s.copyWith(filter: f, expandedId: null));

  Future<bool> refresh() async {
    try {
      final fresh = await _repo.fetchNotices();
      _update((s) => s.copyWith(notices: fresh));
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> toggle(String id) async {
    final s = state.value;
    if (s == null) return;

    final opening = s.expandedId != id;

    _update((s) => s.copyWith(expandedId: opening ? id : null));

    if (opening) await markRead(id);
  }

  Future<void> markRead(String id) async {
    final s = state.value;

    if (s == null || s.markingAll || s.pendingIds.contains(id)) return;

    final target = s.notices.where((n) => n.id == id).firstOrNull;

    if (target == null || target.isRead) return;

    _update(
      (s) => s.copyWith(
        notices: _setRead(s.notices, {id}, true),
        pendingIds: {...s.pendingIds, id},
        failure: null,
      ),
    );

    try {
      await _repo.markRead(id);

      _update((s) => s.copyWith(pendingIds: {...s.pendingIds}..remove(id)));
    } catch (_) {
      _update(
        (s) => s.copyWith(
          notices: _setRead(s.notices, {id}, false),
          pendingIds: {...s.pendingIds}..remove(id),
          failure: SaveFailure(ids: [id]),
        ),
      );
    }
  }

  Future<void> markAllRead() async {
    final s = state.value;

    if (s == null || s.markingAll || s.pendingIds.isNotEmpty) return;

    final ids = s.notices.where((n) => !n.isRead).map((n) => n.id).toSet();

    if (ids.isEmpty) return;

    _update(
      (s) => s.copyWith(
        notices: _setRead(s.notices, ids, true),
        markingAll: true,
        failure: null,
      ),
    );

    try {
      await _repo.markAllRead(ids);

      _update((s) => s.copyWith(markingAll: false));
    } catch (_) {
      _update(
        (s) => s.copyWith(
          notices: _setRead(s.notices, ids, false),
          markingAll: false,
          failure: SaveFailure(ids: ids.toList(), isAll: true),
        ),
      );
    }
  }

  Future<void> retry() async {
    final f = state.value?.failure;

    if (f == null) return;

    _update((s) => s.copyWith(failure: null));

    if (f.isAll) {
      await markAllRead();
    } else {
      await markRead(f.ids.first);
    }
  }
}
