import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:ten_min/core/l10n/relative_time.dart';
import 'package:ten_min/features/notices/domain/notice_category.dart';

void main() {
  setUpAll(initializeDateFormatting);

  // Wednesday noon.
  final now = DateTime(2026, 12, 9, 12);

  test('counts use Bangla digits in Bangla', () {
    expect(formatCount(6, locale: 'en'), '6');
    expect(formatCount(6, locale: 'bn'), '৬');
    expect(formatCount(12, locale: 'bn'), '১২');
  });

  test('notices from this week show the weekday', () {
    final monday = DateTime(2026, 12, 7, 9);
    expect(formatRelativeTime(monday, now, locale: 'en'), 'Mon');
  });

  test('older notices show the date', () {
    final old = DateTime(2026, 11, 30, 10);
    expect(formatRelativeTime(old, now, locale: 'en'), 'Nov 30');
  });

  test('an unknown category from the server falls back to general', () {
    expect(NoticeCategory.fromKey('exams'), NoticeCategory.exams);
    expect(NoticeCategory.fromKey('sports'), NoticeCategory.general);
  });
}
