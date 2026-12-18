import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:resonate/features/auth/model/auth_state.dart';
import 'package:resonate/features/profile/model/social_platform.dart';
import 'package:resonate/features/profile/view/widgets/social_links_row.dart';
import 'package:resonate/features/profile/view/widgets/social_platform_icon.dart';

import '../profile_test_helpers.dart';

void main() {
  final me = fakeAuthUser(uid: 'me');

  Future<void> pumpRow(
    WidgetTester tester, {
    required String uid,
    FakeProfileRepository? repo,
    AuthState? authState,
  }) async {
    await pumpProfilePage(
      tester,
      Scaffold(body: SocialLinksRow(uid: uid)),
      authState: authState ?? AuthState.authenticated(me),
      profileRepo: repo,
    );
  }

  testWidgets('shows nothing when the user has no links', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpRow(tester, uid: 'someone');

      expect(find.byType(IconButton), findsNothing);
    });
  });

  testWidgets('shows one icon per link for someone else', (tester) async {
    await mockNetworkImagesFor(() async {
      final repo = FakeProfileRepository()
        ..socialLinksReturn = [
          'https://twitter.com/ada',
          'https://github.com/ada',
          'https://example.com/ada',
        ];

      await pumpRow(tester, uid: 'someone', repo: repo);

      expect(repo.fetchSocialLinksArg, 'someone');
      expect(find.byType(IconButton), findsNWidgets(3));
      expect(find.byType(FaIcon), findsNWidgets(3));
      expect(find.byTooltip('X'), findsOneWidget);
      expect(find.byTooltip('GitHub'), findsOneWidget);
      // Unknown sites fall back to showing the link itself.
      expect(find.byTooltip('https://example.com/ada'), findsOneWidget);
    });
  });

  testWidgets('uses the session links for your own profile', (tester) async {
    await mockNetworkImagesFor(() async {
      // The repository holds different data, to prove the session wins.
      final repo = FakeProfileRepository()
        ..socialLinksReturn = ['https://github.com/other'];
      final mine = me.copyWith(socialLinks: ['https://instagram.com/me']);

      await pumpRow(
        tester,
        uid: 'me',
        repo: repo,
        authState: AuthState.authenticated(mine),
      );

      expect(find.byTooltip('Instagram'), findsOneWidget);
      expect(find.byTooltip('GitHub'), findsNothing);
    });
  });

  testWidgets('names the platform in the tooltip', (tester) async {
    await mockNetworkImagesFor(() async {
      final repo = FakeProfileRepository()
        ..socialLinksReturn = ['https://linkedin.com/in/ada'];

      await pumpRow(tester, uid: 'someone', repo: repo);

      final button = tester.widget<IconButton>(find.byType(IconButton));
      expect(button.tooltip, 'LinkedIn');
    });
  });

  test('maps each platform to its brand icon', () {
    expect(socialPlatformIcon(SocialPlatform.x), FontAwesomeIcons.xTwitter);
    expect(
      socialPlatformIcon(SocialPlatform.instagram),
      FontAwesomeIcons.instagram,
    );
    expect(
      socialPlatformIcon(SocialPlatform.linkedin),
      FontAwesomeIcons.linkedin,
    );
    expect(socialPlatformIcon(SocialPlatform.github), FontAwesomeIcons.github);
    expect(
      socialPlatformIcon(SocialPlatform.youtube),
      FontAwesomeIcons.youtube,
    );
    expect(
      socialPlatformIcon(SocialPlatform.facebook),
      FontAwesomeIcons.facebook,
    );
    expect(socialPlatformIcon(null), FontAwesomeIcons.link);
  });
}
