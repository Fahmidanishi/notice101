import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice101/core/theme/app_theme.dart';
import 'package:notice101/features/notices/presentation/notices_controller.dart';
import 'package:notice101/features/notices/presentation/notices_state.dart';
import 'package:notice101/features/notices/presentation/widgets/debug_sheet.dart';
import 'package:notice101/features/notices/presentation/widgets/filter_chips.dart';
import 'package:notice101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice101/features/notices/presentation/widgets/state_views.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final data = async.value;
    final sp = context.spacing;

    ref.listen(noticesControllerProvider.select((a) => a.value?.failure), (
      _,
      failure,
    ) {
      if (failure == null) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('snack.save_failed'.tr()),
            action: SnackBarAction(
              label: 'state.retry'.tr(),
              onPressed: controller.retry,
            ),
          ),
        );
    });

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('notices.title'.tr()),
            if (data != null && data.unreadCount > 0) ...[
              SizedBox(width: sp.sm),
              _UnreadBadge(count: data.unreadCount),
            ],
          ],
        ),
        actions: [
          if (data != null)
            TextButton(
              onPressed: data.unreadCount == 0 || data.markingAll
                  ? null
                  : controller.markAllRead,
              child: Text('notices.mark_all_read'.tr()),
            ),
          const _MoreMenu(),
        ],
      ),
      body: async.when(
        loading: () => const NoticesSkeleton(),
        error: (_, _) => Center(
          child: StateMessage(
            isError: true,
            icon: Icons.warning_amber_rounded,
            title: 'state.error_title'.tr(),
            body: 'state.error_body'.tr(),
            onRetry: () => ref.invalidate(noticesControllerProvider),
          ),
        ),
        data: (s) => s.notices.isEmpty
            ? RefreshIndicator(
                onRefresh: controller.refresh,
                child: ScrollableCenter(
                  child: StateMessage(
                    icon: Icons.campaign_outlined,
                    title: 'state.empty_title'.tr(),
                    body: 'state.empty_body'.tr(),
                  ),
                ),
              )
            : _Content(state: s),
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.state});

  final NoticesState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.read(noticesControllerProvider.notifier);
    final sp = context.spacing;
    final items = state.visible;
    final isUnreadFilter = state.filter == NoticeFilter.unread;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: sp.md),
          child: FilterChips(selected: state.filter, onSelected: c.setFilter),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              final ok = await c.refresh();

              if (!ok && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('snack.refresh_failed'.tr())),
                );
              }
            },
            child: items.isEmpty
                ? ScrollableCenter(
                    child: StateMessage(
                      icon: isUnreadFilter
                          ? Icons.check_circle_outline
                          : Icons.inbox_outlined,
                      title:
                          (isUnreadFilter
                                  ? 'state.caught_up_title'
                                  : 'state.empty_category')
                              .tr(),
                      body: isUnreadFilter ? 'state.caught_up_body'.tr() : '',
                    ),
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(sp.md),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => SizedBox(height: sp.sm),
                    itemBuilder: (_, i) {
                      final n = items[i];

                      return NoticeCard(
                        key: ValueKey(n.id),
                        notice: n,
                        expanded: state.expandedId == n.id,
                        onTap: () => c.toggle(n.id),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sp = context.spacing;

    final text = NumberFormat.decimalPattern(
      context.locale.languageCode,
    ).format(count);

    return Semantics(
      label: 'notices.unread_count'.tr(args: [text]),
      excludeSemantics: true,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: sp.sm, vertical: sp.xs),
        decoration: BoxDecoration(
          color: cs.primary,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: cs.onPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _MoreMenu extends StatelessWidget {
  const _MoreMenu();

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
    onSelected: (v) {
      if (v == 'lang') {
        context.setLocale(
          context.locale.languageCode == 'en'
              ? const Locale('bn')
              : const Locale('en'),
        );
      } else {
        showModalBottomSheet<void>(
          context: context,
          builder: (_) => const DebugSheet(),
        );
      }
    },
    itemBuilder: (_) => [
      PopupMenuItem(value: 'lang', child: Text('menu.switch_language'.tr())),
      if (kDebugMode)
        PopupMenuItem(value: 'debug', child: Text('debug.title'.tr())),
    ],
  );
}
