/// The kind of notice. The API sends these as lowercase strings.
enum NoticeCategory {
  exams,
  classes,
  general;

  /// Unknown values fall back to [general] so a new server category never
  /// breaks the list.
  static NoticeCategory fromKey(String key) => NoticeCategory.values.firstWhere(
    (c) => c.name == key,
    orElse: () => NoticeCategory.general,
  );
}
