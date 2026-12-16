import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice101/core/theme/app_theme.dart';
import 'package:notice101/core/utils/time_format.dart';
import 'package:notice101/features/notices/domain/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.onTap,
  });

  final Notice notice;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final sp = context.spacing;
    final unread = !notice.isRead;
    final faded = notice.isRead && !expanded;
    final category = 'filter.${notice.category.name}'.tr();

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: faded ? 0.6 : 1,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: unread ? 2 : 0,
        color: unread ? cs.primaryContainer : cs.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: unread ? cs.primary : cs.outlineVariant,
            width: unread ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(sp.md),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.topCenter,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CategoryIcon(category: notice.category),
                      SizedBox(width: sp.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.title(lang),
                              maxLines: expanded ? null : 2,
                              overflow: expanded
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              style: tt.titleMedium?.copyWith(
                                fontWeight: unread
                                    ? FontWeight.w800
                                    : FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: sp.xs),
                            Text(
                              '${relativeTime(context, notice.publishedAt)} · $category',
                              style: tt.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      if (unread) const _NewPill(),
                      Icon(expanded ? Icons.expand_less : Icons.expand_more),
                    ],
                  ),
                  if (expanded)
                    Padding(
                      padding: EdgeInsets.only(top: sp.md),
                      child: Text(notice.body(lang), style: tt.bodyLarge),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NewPill extends StatelessWidget {
  const _NewPill();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sp = context.spacing;

    return Container(
      margin: EdgeInsets.only(right: sp.xs),
      padding: EdgeInsets.symmetric(horizontal: sp.sm, vertical: sp.xs),
      decoration: BoxDecoration(
        color: cs.primary,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: cs.onPrimary),
          SizedBox(width: sp.xs),
          Text(
            'notices.new'.tr(),
            style: TextStyle(
              color: cs.onPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.category});

  final NoticeCategory category;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final icon = switch (category) {
      NoticeCategory.exams => Icons.assignment_outlined,
      NoticeCategory.classes => Icons.videocam_outlined,
      NoticeCategory.general => Icons.campaign_outlined,
    };

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: cs.primary),
    );
  }
}
