import 'package:easy_localization/easy_localization.dart';

import 'locale_keys.g.dart';

/// Formats [published] relative to [now] the way the wireframes show it:
/// "Just now", "12 min ago", "2 h ago", "Yesterday", "Mon", then "3 Dec".
///
/// [now] should be the server's clock (`server_time`), not the device's, so
/// a phone with a wrong clock still shows sensible times. Numbers use the
/// locale's digits, so Bangla shows "২ ঘণ্টা আগে".
String formatRelativeTime(
  DateTime published,
  DateTime now, {
  required String locale,
}) {
  final digits = NumberFormat.decimalPattern(locale);
  final local = published.toLocal();
  final today = now.toLocal();
  final diff = today.difference(local);

  if (diff.inMinutes < 1) return LocaleKeys.time_just_now.tr();
  if (diff.inMinutes < 60) {
    return LocaleKeys.time_minutes_ago.plural(diff.inMinutes, format: digits);
  }

  final dayGap = _dateOnly(today).difference(_dateOnly(local)).inDays;
  if (dayGap == 0) {
    return LocaleKeys.time_hours_ago.plural(diff.inHours, format: digits);
  }
  if (dayGap == 1) return LocaleKeys.time_yesterday.tr();
  if (dayGap < 7) return DateFormat.E(locale).format(local);
  return DateFormat.MMMd(locale).format(local);
}

/// Formats a plain count in the locale's digits ("3" or "৩").
String formatCount(int value, {required String locale}) =>
    NumberFormat.decimalPattern(locale).format(value);

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
