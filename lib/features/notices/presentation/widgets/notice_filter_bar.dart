import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/theme_x.dart';
import '../../domain/notice_category.dart';
import '../controllers/notice_filter.dart';
import 'category_style.dart';

/// The filter chips: All, Unread (with the unread count badge), then one
/// per category. A single choice, so it reads like the wireframe.
class NoticeFilterBar extends ConsumerWidget {
  const NoticeFilterBar({super.key, required this.unreadCount});

  final int unreadCount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final selected = ref.watch(noticeFilterControllerProvider);
    final controller = ref.read(noticeFilterControllerProvider.notifier);

    Widget chip(NoticeFilter filter, String label, {int? count}) {
      return _FilterChoice(
        label: label,
        count: count,
        selected: selected == filter,
        onSelected: () => controller.select(filter),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(spacing.lg, spacing.xs, spacing.lg, 0),
      child: Wrap(
        spacing: spacing.sm,
        runSpacing: spacing.sm,
        children: [
          chip(const NoticeFilter.all(), context.tr(LocaleKeys.filters_all)),
          chip(
            const NoticeFilter.unread(),
            context.tr(LocaleKeys.filters_unread),
            count: unreadCount,
          ),
          for (final category in NoticeCategory.values)
            chip(
              NoticeFilter.category(category),
              context.tr(category.labelKey),
            ),
        ],
      ),
    );
  }
}

class _FilterChoice extends StatelessWidget {
  const _FilterChoice({
    required this.label,
    required this.selected,
    required this.onSelected,
    this.count,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final count = this.count;
    final showBadge = count != null && count > 0;

    return ChoiceChip(
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onSelected(),
      labelStyle: context.text.labelLarge?.copyWith(
        color: selected ? colors.onPrimary : colors.onSurface,
      ),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          if (showBadge) ...[
            SizedBox(width: context.spacing.xs),
            Badge(
              // The number pops when it changes, so the count-down is
              // visible the moment a notice is opened.
              label: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: Text(
                  formatCount(count, locale: context.locale.languageCode),
                  key: ValueKey(count),
                  semanticsLabel: context.plural(
                    LocaleKeys.notices_unread_count,
                    count,
                  ),
                ),
              ),
              backgroundColor: selected ? colors.onPrimary : colors.primary,
              textColor: selected ? colors.primary : colors.onPrimary,
            ),
          ],
        ],
      ),
    );
  }
}
