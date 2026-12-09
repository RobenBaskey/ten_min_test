import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/theme/theme_x.dart';

/// Placeholder rows shown while notices load, shaped like the wireframe:
/// a square tile and two bars per row. They pulse gently, and stay still
/// when the system asks for reduced motion.
class SkeletonList extends StatefulWidget {
  const SkeletonList({super.key, this.rows = 5});

  final int rows;

  @override
  State<SkeletonList> createState() => _SkeletonListState();
}

class _SkeletonListState extends State<SkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final palette = context.palette;

    return Semantics(
      label: context.tr(LocaleKeys.states_loading),
      liveRegion: true,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _pulse,
          builder: (context, _) {
            final color = Color.lerp(
              palette.skeletonBase,
              palette.skeletonHighlight,
              _pulse.value,
            )!;
            return Padding(
              padding: EdgeInsets.all(spacing.lg),
              child: Column(
                children: [
                  for (var i = 0; i < widget.rows; i++)
                    Padding(
                      padding: EdgeInsets.only(bottom: spacing.lg),
                      child: _SkeletonRow(color: color),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final tile = spacing.iconTile * 1.2;

    Widget bar(double widthFactor) => FractionallySizedBox(
      widthFactor: widthFactor,
      alignment: Alignment.centerLeft,
      child: Container(
        height: spacing.md,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(spacing.radiusSm),
        ),
      ),
    );

    return Row(
      children: [
        Container(
          width: tile,
          height: tile,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(spacing.radiusMd),
          ),
        ),
        SizedBox(width: spacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              bar(1),
              SizedBox(height: spacing.sm),
              bar(.55),
            ],
          ),
        ),
      ],
    );
  }
}
