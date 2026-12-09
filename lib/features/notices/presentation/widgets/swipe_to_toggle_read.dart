import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/theme/theme_x.dart';

/// Swipe a card either way to mark it read or unread. The card springs back
/// instead of leaving the list; the screen then shows a snackbar with Undo.
class SwipeToToggleRead extends StatelessWidget {
  const SwipeToToggleRead({
    super.key,
    required this.id,
    required this.isRead,
    required this.onToggle,
    required this.child,
  });

  final String id;
  final bool isRead;
  final VoidCallback onToggle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('swipe-$id'),
      confirmDismiss: (_) async {
        unawaited(HapticFeedback.selectionClick());
        onToggle();
        return false;
      },
      background: _SwipeBackground(
        isRead: isRead,
        alignment: AlignmentDirectional.centerStart,
      ),
      secondaryBackground: _SwipeBackground(
        isRead: isRead,
        alignment: AlignmentDirectional.centerEnd,
      ),
      child: child,
    );
  }
}

/// What the swipe will do, shown under the card as it slides away.
class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.isRead, required this.alignment});

  final bool isRead;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.colors;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.xl),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(spacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isRead
                ? Icons.mark_email_unread_outlined
                : Icons.mark_email_read_outlined,
            color: colors.primary,
          ),
          SizedBox(width: spacing.sm),
          Text(
            context.tr(
              isRead
                  ? LocaleKeys.swipe_mark_unread
                  : LocaleKeys.swipe_mark_read,
            ),
            style: context.text.labelLarge?.copyWith(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
