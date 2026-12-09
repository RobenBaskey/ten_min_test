import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/theme_x.dart';
import '../../domain/notice.dart';
import 'attachment_chip.dart';
import 'category_style.dart';

/// One notice. Tapping opens it in place to show the full text.
///
/// Unread does not rely on colour alone: an unread card has a bold title, a
/// "New" text label and an accent bar, and screen readers hear "Unread".
/// Read cards fade back, except while open so the text stays easy to read.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.serverTime,
    required this.expanded,
    required this.onTap,
    required this.onToggleRead,
  });

  final Notice notice;
  final DateTime serverTime;
  final bool expanded;
  final VoidCallback onTap;

  /// Same as a swipe. Offered to screen readers as a custom action, since
  /// a swipe is hard to discover without sight.
  final VoidCallback onToggleRead;

  static const _motion = Duration(milliseconds: 220);

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final palette = context.palette;
    final lang = context.locale.languageCode;
    final unread = !notice.isRead;

    final meta = [
      formatRelativeTime(notice.publishedAt, serverTime, locale: lang),
      context.tr(notice.category.labelKey),
    ].join(' · ');

    final content = Padding(
      padding: EdgeInsets.all(spacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CategoryTile(icon: notice.category.icon),
          SizedBox(width: spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notice.title(lang),
                  style: context.text.titleSmall?.copyWith(
                    fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
                SizedBox(height: spacing.xxs),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: meta),
                      // A small hint, while closed, that there is a link.
                      if (notice.link != null && !expanded)
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                              start: spacing.xs,
                            ),
                            child: Icon(
                              Icons.attach_file,
                              size: context.text.bodySmall?.fontSize,
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                    ],
                  ),
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                AnimatedSize(
                  duration: _motion,
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: expanded
                      ? Padding(
                          padding: EdgeInsets.only(top: spacing.sm),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notice.body(lang),
                                style: context.text.bodyMedium,
                              ),
                              if (notice.link case final link?) ...[
                                SizedBox(height: spacing.sm),
                                AttachmentChip(link: link),
                              ],
                            ],
                          ),
                        )
                      : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          ),
          if (unread) ...[SizedBox(width: spacing.sm), const _NewLabel()],
        ],
      ),
    );

    return Semantics(
      button: true,
      expanded: expanded,
      hint: context.tr(
        expanded
            ? LocaleKeys.notices_collapse_hint
            : LocaleKeys.notices_expand_hint,
      ),
      customSemanticsActions: {
        CustomSemanticsAction(
          label: context.tr(
            unread ? LocaleKeys.swipe_mark_read : LocaleKeys.swipe_mark_unread,
          ),
        ): onToggleRead,
      },
      child: Card(
        child: InkWell(
          onTap: onTap,
          // The accent bar is drawn over the leading edge, so read and
          // unread cards keep their content aligned.
          child: Stack(
            children: [
              AnimatedOpacity(
                duration: _motion,
                opacity: unread || expanded ? 1 : palette.readOpacity,
                child: content,
              ),
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                child: AnimatedContainer(
                  duration: _motion,
                  width: unread ? spacing.accentBar : 0,
                  color: palette.unreadAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final size = context.spacing.iconTile;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: context.palette.iconTile,
        borderRadius: BorderRadius.circular(context.spacing.radiusSm),
      ),
      child: Icon(icon, size: size * .55, color: context.colors.primary),
    );
  }
}

class _NewLabel extends StatelessWidget {
  const _NewLabel();

  @override
  Widget build(BuildContext context) {
    return Text(
      context.tr(LocaleKeys.notices_new),
      semanticsLabel: context.tr(LocaleKeys.notices_unread_status),
      style: context.text.labelMedium?.copyWith(
        color: context.palette.unreadAccent,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
