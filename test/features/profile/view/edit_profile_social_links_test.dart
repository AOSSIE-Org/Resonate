import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:resonate/features/auth/data/repositories/auth_repository.dart';
import 'package:resonate/features/auth/model/auth_state.dart';
import 'package:resonate/features/profile/data/repositories/profile_repository.dart';
import 'package:resonate/features/profile/model/social_platform.dart';
import 'package:resonate/features/profile/view/pages/edit_profile_page.dart';
import 'package:resonate/features/stories/data/repositories/stories_repository.dart';
import 'package:resonate/l10n/app_localizations.dart';
import 'package:resonate/routes/app_router.dart';
import 'package:resonate/utils/ui_sizes.dart';

import '../../../helpers/test_root_container.dart';
import '../profile_test_helpers.dart';

/// Like profileTestApp, but wired to the navigator that toasts draw on.
Widget toastTestApp(Widget child) {
  return MaterialApp(
    navigatorKey: rootNavigatorKey,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: const [Locale('en')],
    home: Builder(
      builder: (context) {
        UiSizes.init(context);
        return child;
      },
    ),
  );
}

void main() {
  late FakeProfileRepository repo;

  setUp(() => repo = FakeProfileRepository());

  Future<void> pumpEditProfile(
    WidgetTester tester, {
    List<String> savedLinks = const [],
  }) async {
    tester.view.physicalSize = const Size(1200, 4000);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(
            AuthState.authenticated(
              fakeAuthUser(
                displayName: 'Test User',
                userName: 'TestUser',
              ).copyWith(socialLinks: savedLinks),
            ),
          ),
        ),
        profileRepositoryProvider.overrideWithValue(repo),
        storiesRepositoryProvider.overrideWithValue(FakeStoriesRepository()),
        ...activityStatusOverrides(),
        ...achievementOverrides(),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authSessionProvider.future);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: toastTestApp(const EditProfilePage()),
      ),
    );
    await tester.pumpAndSettle();
  }

  // Name and username come first; link fields follow.
  Finder linkField(int index) => find.byType(TextFormField).at(index + 2);
  Finder addButton() => find.text('Add link');
  Finder saveButton() => find.widgetWithText(ElevatedButton, 'Save changes');

  Future<void> addLink(WidgetTester tester) async {
    await tester.ensureVisible(addButton());
    await tester.tap(addButton());
    await tester.pumpAndSettle();
  }

  Future<void> tapSave(WidgetTester tester) async {
    await tester.ensureVisible(saveButton());
    await tester.pumpAndSettle();
    await tester.tap(saveButton());
    await tester.pumpAndSettle();
  }

  testWidgets('shows saved links as prefilled fields', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpEditProfile(
        tester,
        savedLinks: ['https://twitter.com/ada', 'https://github.com/ada'],
      );

      expect(find.text('Social links'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(4));
      expect(
        tester.widget<TextFormField>(linkField(0)).controller?.text,
        'https://twitter.com/ada',
      );
    });
  });

  testWidgets('add link appends an empty numbered field', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpEditProfile(tester);

      await addLink(tester);

      expect(find.byType(TextFormField), findsNWidgets(3));
      expect(find.text('Link 1'), findsOneWidget);
    });
  });

  testWidgets('the label and icon follow the platform as you type', (
    tester,
  ) async {
    await mockNetworkImagesFor(() async {
      await pumpEditProfile(tester);
      await addLink(tester);

      // Recognised before ".com" is typed.
      await tester.enterText(linkField(0), 'www.twitter');
      await tester.pumpAndSettle();

      expect(find.text('X'), findsOneWidget);
      expect(find.text('Link 1'), findsNothing);
      expect(find.byType(FaIcon), findsOneWidget);
    });
  });

  testWidgets('a bad link shows the validation message and blocks saving', (
    tester,
  ) async {
    await mockNetworkImagesFor(() async {
      await pumpEditProfile(tester);
      await addLink(tester);

      await tester.enterText(linkField(0), 'not a link');
      await tester.pumpAndSettle();
      expect(
        find.text('Enter a valid link, like twitter.com/username'),
        findsOneWidget,
      );

      await tapSave(tester);
      expect(repo.updateSocialLinksArgs, isNull);
    });
  });

  testWidgets('refuses an extra link past the limit and says why', (
    tester,
  ) async {
    await mockNetworkImagesFor(() async {
      await pumpEditProfile(
        tester,
        savedLinks: [
          for (var i = 0; i < SocialLinks.maxLinks; i++)
            'https://example.com/$i',
        ],
      );
      expect(
        find.byType(TextFormField),
        findsNWidgets(SocialLinks.maxLinks + 2),
      );

      await addLink(tester);

      expect(
        find.byType(TextFormField),
        findsNWidgets(SocialLinks.maxLinks + 2),
      );
      expect(
        find.text('You can add up to 7 links. Remove one to add another.'),
        findsOneWidget,
      );
      // The toast removes itself on a timer.
      await tester.pump(const Duration(seconds: 3));
    });
  });

  testWidgets('remove drops the field', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpEditProfile(
        tester,
        savedLinks: ['https://twitter.com/ada', 'https://github.com/ada'],
      );

      await tester.ensureVisible(find.byTooltip('Remove link').first);
      await tester.tap(find.byTooltip('Remove link').first);
      await tester.pumpAndSettle();

      expect(find.byType(TextFormField), findsNWidgets(3));
      expect(
        tester.widget<TextFormField>(linkField(0)).controller?.text,
        'https://github.com/ada',
      );
    });
  });

  testWidgets('save sends the cleaned links to the repository', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpEditProfile(tester);
      await addLink(tester);
      await addLink(tester);

      await tester.enterText(linkField(0), ' twitter.com/ada ');
      await tester.pumpAndSettle();

      await tapSave(tester);

      expect(repo.updateSocialLinksArgs?.links, ['https://twitter.com/ada']);
      // Let the success toast clear its timer.
      await tester.pump(const Duration(seconds: 3));
    });
  });
}
