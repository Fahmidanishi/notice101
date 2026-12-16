import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice101/core/theme/app_theme.dart';

class StateMessage extends StatelessWidget {
  const StateMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.isError = false,
    this.onRetry,
  });

  final IconData icon;
  final String title, body;
  final bool isError;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final sp = context.spacing;

    return Padding(
      padding: EdgeInsets.all(sp.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: isError ? cs.errorContainer : cs.primaryContainer,
            child: Icon(icon, size: 36, color: isError ? cs.error : cs.primary),
          ),
          SizedBox(height: sp.md),
          Text(
            title,
            textAlign: TextAlign.center,
            style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          SizedBox(height: sp.xs),
          Text(body, textAlign: TextAlign.center, style: tt.bodyMedium),
          if (onRetry != null) ...[
            SizedBox(height: sp.md),
            FilledButton(onPressed: onRetry, child: Text('state.retry'.tr())),
          ],
        ],
      ),
    );
  }
}

/// Lets pull-to-refresh work even when there is nothing to scroll.
class ScrollableCenter extends StatelessWidget {
  const ScrollableCenter({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) => SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: c.maxHeight),
        child: Center(child: child),
      ),
    ),
  );
}

class NoticesSkeleton extends StatefulWidget {
  const NoticesSkeleton({super.key});

  @override
  State<NoticesSkeleton> createState() => _NoticesSkeletonState();
}

class _NoticesSkeletonState extends State<NoticesSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _bone(Color color, {double? w, required double h}) => Container(
    width: w,
    height: h,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(8),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    final sp = context.spacing;

    return Semantics(
      label: 'state.loading'.tr(),
      child: FadeTransition(
        opacity: Tween<double>(begin: 0.4, end: 1).animate(_c),
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.all(sp.md),
          itemCount: 6,
          separatorBuilder: (_, _) => SizedBox(height: sp.md),
          itemBuilder: (_, _) => Row(
            children: [
              _bone(color, w: 48, h: 48),
              SizedBox(width: sp.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _bone(color, h: 14),
                    SizedBox(height: sp.sm),
                    _bone(color, w: 120, h: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
