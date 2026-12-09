import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/theme/theme_x.dart';

/// Shown inside an open notice that has a link. Opens it in the browser;
/// if that is not possible, a snackbar says so.
class AttachmentChip extends StatelessWidget {
  const AttachmentChip({super.key, required this.link});

  final String link;

  Future<void> _open(BuildContext context) async {
    final uri = Uri.tryParse(link);
    final opened =
        uri != null &&
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        ).catchError((_) => false);
    if (opened || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(context.tr(LocaleKeys.feedback_link_failed))),
      );
  }

  @override
  Widget build(BuildContext context) {
    final host = Uri.tryParse(link)?.host ?? '';

    return Semantics(
      link: true,
      label: context.tr(LocaleKeys.attachment_semantics),
      excludeSemantics: true,
      child: ActionChip(
        avatar: Icon(Icons.attach_file, color: context.colors.primary),
        label: Text(
          host.isEmpty
              ? context.tr(LocaleKeys.attachment_label)
              : '${context.tr(LocaleKeys.attachment_label)} · $host',
          overflow: TextOverflow.ellipsis,
        ),
        shape: StadiumBorder(side: BorderSide(color: context.colors.outline)),
        backgroundColor: context.palette.iconTile,
        onPressed: () => _open(context),
      ),
    );
  }
}
