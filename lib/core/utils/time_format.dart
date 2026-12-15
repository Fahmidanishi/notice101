import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

String relativeTime(BuildContext context, DateTime t) {
  final lang = context.locale.languageCode;
  final nf = NumberFormat.decimalPattern(lang);
  final now = DateTime.now();
  final diff = now.difference(t);

  if (diff.inMinutes < 1) return 'time.now'.tr();

  if (diff.inMinutes < 60) {
    return 'time.min_ago'.tr(args: [nf.format(diff.inMinutes)]);
  }

  final days = DateTime(
    now.year,
    now.month,
    now.day,
  ).difference(DateTime(t.year, t.month, t.day)).inDays;

  if (days == 0) {
    return 'time.h_ago'.tr(args: [nf.format(diff.inHours)]);
  }

  if (days == 1) return 'time.yesterday'.tr();

  if (days < 7) return DateFormat.E(lang).format(t);

  return DateFormat.MMMd(lang).format(t);
}
