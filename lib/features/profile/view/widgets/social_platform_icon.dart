import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:resonate/features/profile/model/social_platform.dart';

/// Icon shown for a recognised platform, or a generic link icon otherwise.
FaIconData socialPlatformIcon(SocialPlatform? platform) => switch (platform) {
  SocialPlatform.x => FontAwesomeIcons.xTwitter,
  SocialPlatform.instagram => FontAwesomeIcons.instagram,
  SocialPlatform.linkedin => FontAwesomeIcons.linkedin,
  SocialPlatform.github => FontAwesomeIcons.github,
  SocialPlatform.youtube => FontAwesomeIcons.youtube,
  SocialPlatform.facebook => FontAwesomeIcons.facebook,
  null => FontAwesomeIcons.link,
};
