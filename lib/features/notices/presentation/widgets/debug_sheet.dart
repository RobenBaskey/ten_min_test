import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/theme/theme_x.dart';
import '../../domain/debug_controls.dart';
import '../controllers/notices_controller.dart';

/// App bar button that opens [DebugSheet]. Only built outside release mode.
class DebugButton extends StatelessWidget {
  const DebugButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.tr(LocaleKeys.debug_open),
      icon: const Icon(Icons.bug_report_outlined),
      onPressed: () => unawaited(
        showModalBottomSheet<void>(
          context: context,
          showDragHandle: true,
          builder: (_) => const DebugSheet(),
        ),
      ),
    );
  }
}

/// Switches that make the next load or save fail once, or the next load
/// come back empty. Used to show the error state, the empty state and the
/// rollback without editing code.
class DebugSheet extends ConsumerStatefulWidget {
  const DebugSheet({super.key});

  @override
  ConsumerState<DebugSheet> createState() => _DebugSheetState();
}

class _DebugSheetState extends ConsumerState<DebugSheet> {
  late final DebugControls _controls = ref.read(debugControlsProvider);

  void _update(DebugFlags flags) => setState(() => _controls.flags = flags);

  @override
  Widget build(BuildContext context) {
    final flags = _controls.flags;
    final spacing = context.spacing;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: spacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr(LocaleKeys.debug_open),
                    style: context.text.titleMedium,
                  ),
                  SizedBox(height: spacing.xs),
                  Text(
                    context.tr(LocaleKeys.debug_subtitle),
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            SwitchListTile(
              title: Text(context.tr(LocaleKeys.debug_fail_next_load)),
              value: flags.failNextLoad,
              onChanged: (v) => _update(flags.copyWith(failNextLoad: v)),
            ),
            SwitchListTile(
              title: Text(context.tr(LocaleKeys.debug_fail_next_save)),
              value: flags.failNextSave,
              onChanged: (v) => _update(flags.copyWith(failNextSave: v)),
            ),
            SwitchListTile(
              title: Text(context.tr(LocaleKeys.debug_return_empty)),
              value: flags.emptyNextLoad,
              onChanged: (v) => _update(flags.copyWith(emptyNextLoad: v)),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.lg),
              child: FilledButton.tonal(
                onPressed: () {
                  final notices = ref.read(noticesControllerProvider.notifier);
                  Navigator.of(context).pop();
                  unawaited(notices.retry());
                },
                child: Text(context.tr(LocaleKeys.debug_reload)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
