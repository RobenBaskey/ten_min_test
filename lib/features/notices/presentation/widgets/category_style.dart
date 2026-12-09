import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../../domain/notice_category.dart';

/// How each category looks on screen.
extension NoticeCategoryStyle on NoticeCategory {
  IconData get icon => switch (this) {
    NoticeCategory.exams => Icons.campaign_outlined,
    NoticeCategory.classes => Icons.videocam_outlined,
    NoticeCategory.general => Icons.description_outlined,
  };

  String get labelKey => switch (this) {
    NoticeCategory.exams => LocaleKeys.categories_exams,
    NoticeCategory.classes => LocaleKeys.categories_classes,
    NoticeCategory.general => LocaleKeys.categories_general,
  };
}
