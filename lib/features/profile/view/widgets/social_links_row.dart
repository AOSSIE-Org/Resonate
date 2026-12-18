import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:resonate/features/profile/data/social_links.dart';
import 'package:resonate/features/profile/model/social_platform.dart';
import 'package:resonate/features/profile/view/widgets/social_platform_icon.dart';
import 'package:resonate/l10n/app_localizations.dart';
import 'package:resonate/shared/widgets/snackbar.dart';
import 'package:resonate/utils/enums/log_type.dart';
import 'package:resonate/utils/ui_sizes.dart';
import 'package:url_launcher/url_launcher.dart';

/// Tappable icons for a user's social links, shown on their profile.
class SocialLinksRow extends ConsumerWidget {
  const SocialLinksRow({super.key, required this.uid});

  final String uid;

  Future<void> _open(BuildContext context, String link) async {
    final l10n = AppLocalizations.of(context)!;
    final uri = Uri.tryParse(link);
    var opened = false;
    // Only web links are ever stored, but check again before launching.
    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      try {
        opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        opened = false;
      }
    }
    if (!opened) {
      customSnackbar(l10n.error, l10n.couldNotOpenLink, LogType.error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final links = ref.watch(socialLinksProvider(uid)).value ?? const <String>[];
    if (links.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(top: UiSizes.height_10),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: UiSizes.width_10,
        children: [
          for (final link in links)
            Builder(
              builder: (context) {
                final platform = SocialLinks.detectPlatform(link);
                return IconButton(
                  tooltip: platform?.label ?? link,
                  icon: FaIcon(socialPlatformIcon(platform)),
                  color: Theme.of(context).colorScheme.primary,
                  onPressed: () => _open(context, link),
                );
              },
            ),
        ],
      ),
    );
  }
}
