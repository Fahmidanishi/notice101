import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice101/core/theme/app_theme.dart';
import 'package:notice101/features/notices/presentation/notices_state.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final NoticeFilter selected;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final sp = context.spacing;

    return Wrap(
      spacing: sp.sm,
      runSpacing: sp.xs,
      children: [
        for (final f in NoticeFilter.values)
          ChoiceChip(
            label: Text('filter.${f.name}'.tr()),
            selected: f == selected,
            onSelected: (_) => onSelected(f),
          ),
      ],
    );
  }
}
