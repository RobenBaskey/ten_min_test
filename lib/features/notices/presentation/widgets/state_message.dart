import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/theme/theme_x.dart';

/// A centred icon, title and message, with an optional Retry button.
/// Used for the empty, "all caught up" and error states.
class StateMessage extends StatelessWidget {
  const StateMessage({
    super.key,
    required this.icon,
    required this.titleKey,
    required this.messageKey,
    this.isError = false,
    this.onRetry,
  });

  /// "No notices yet".
  const StateMessage.noNotices({super.key})
    : icon = Icons.campaign_outlined,
      titleKey = LocaleKeys.states_empty_title,
      messageKey = LocaleKeys.states_empty_body,
      isError = false,
      onRetry = null;

  /// The Unread filter with nothing left to read.
  const StateMessage.caughtUp({super.key})
    : icon = Icons.done_all,
      titleKey = LocaleKeys.states_caught_up_title,
      messageKey = LocaleKeys.states_caught_up_body,
      isError = false,
      onRetry = null;

  /// A category chip with no notices in it.
  const StateMessage.emptyCategory({super.key})
    : icon = Icons.inbox_outlined,
      titleKey = LocaleKeys.states_category_empty_title,
      messageKey = LocaleKeys.states_category_empty_body,
      isError = false,
      onRetry = null;

  /// "Couldn't load notices" with Retry. No raw error text.
  const StateMessage.loadFailed({super.key, required VoidCallback this.onRetry})
    : icon = Icons.warning_amber_rounded,
      titleKey = LocaleKeys.states_error_title,
      messageKey = LocaleKeys.states_error_body,
      isError = true;

  final IconData icon;

  /// Translation keys; translated in [build] so a language switch
  /// updates the message.
  final String titleKey;
  final String messageKey;
  final bool isError;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final palette = context.palette;
    final circle = spacing.iconTile * 2;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: circle,
              height: circle,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isError
                    ? palette.errorIllustration
                    : palette.emptyIllustration,
              ),
              child: Icon(
                icon,
                size: circle * .45,
                color: isError
                    ? context.colors.onSurfaceVariant
                    : context.colors.primary,
              ),
            ),
            SizedBox(height: spacing.lg),
            Text(
              context.tr(titleKey),
              textAlign: TextAlign.center,
              style: context.text.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: spacing.xs),
            Text(
              context.tr(messageKey),
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
            if (onRetry != null) ...[
              SizedBox(height: spacing.lg),
              FilledButton(
                onPressed: onRetry,
                child: Text(context.tr(LocaleKeys.actions_retry)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
