import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resonate/features/auth/data/repositories/auth_repository.dart';
import 'package:resonate/features/auth/model/auth_state.dart';
import 'package:resonate/features/profile/data/repositories/profile_repository.dart';
import 'package:resonate/features/profile/model/edit_profile_state.dart';
import 'package:resonate/features/profile/viewmodel/edit_profile_notifier.dart';

import '../../../helpers/test_root_container.dart';
import '../fake_profile_repository.dart';

void main() {
  late FakeProfileRepository repo;
  late FakeAuthRepository auth;
  late ProviderContainer container;

  setUp(() {
    repo = FakeProfileRepository();
  });

  Future<void> signIn({List<String> socialLinks = const []}) async {
    auth = FakeAuthRepository(
      AuthState.authenticated(
        fakeAuthUser(
          uid: 'u1',
          displayName: 'Test User',
          userName: 'testuser',
        ).copyWith(socialLinks: socialLinks),
      ),
    );
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRepositoryProvider.overrideWithValue(repo),
      ],
    );
    addTearDown(container.dispose);
    await container.read(authSessionProvider.future);
  }

  EditProfile notifier() => container.read(editProfileProvider.notifier);

  group('cleanLinks', () {
    setUp(() => signIn());

    test('trims, adds https and keeps the original order', () {
      expect(
        notifier().cleanLinks([' twitter.com/me ', 'http://example.com']),
        ['https://twitter.com/me', 'http://example.com'],
      );
    });

    test('drops blank rows', () {
      expect(notifier().cleanLinks(['', '   ', 'github.com/me']), [
        'https://github.com/me',
      ]);
    });

    test(
      'drops duplicates that differ only by host case, keeping the first',
      () {
        expect(notifier().cleanLinks(['Twitter.com/me', 'twitter.com/me']), [
          'https://Twitter.com/me',
        ]);
      },
    );
    test('keeps links whose paths differ only by case', () {
      expect(
        notifier().cleanLinks([
          'https://example.com/Profile',
          'https://example.com/profile',
        ]),
        ['https://example.com/Profile', 'https://example.com/profile'],
      );
    });

    test('still drops links that differ only by scheme or host case', () {
      expect(
        notifier().cleanLinks([
          'https://Example.com/profile',
          'HTTPS://example.COM/profile',
        ]),
        ['https://Example.com/profile'],
      );
    });
  });

  group('isLinksChanged', () {
    test('is false when the cleaned links match the saved ones', () async {
      await signIn(socialLinks: ['https://twitter.com/me']);
      expect(notifier().isLinksChanged([' twitter.com/me ']), false);
    });

    test('ignores blank rows when nothing is saved', () async {
      await signIn();
      expect(notifier().isLinksChanged(['', '  ']), false);
    });

    test('is true when a link is added or removed', () async {
      await signIn(socialLinks: ['https://twitter.com/me']);
      expect(
        notifier().isLinksChanged(['twitter.com/me', 'github.com/me']),
        true,
      );
      expect(notifier().isLinksChanged([]), true);
    });

    test('is true when a link is edited', () async {
      await signIn(socialLinks: ['https://twitter.com/me']);
      expect(notifier().isLinksChanged(['twitter.com/other']), true);
    });

    test('is true when the order changes', () async {
      await signIn(
        socialLinks: ['https://a.example.com', 'https://b.example.com'],
      );
      expect(
        notifier().isLinksChanged(['b.example.com', 'a.example.com']),
        true,
      );
    });
  });

  group('saveProfile with links', () {
    test('persists cleaned links and refreshes the signed-in user', () async {
      await signIn();
      final before = auth.loadCount;

      final result = await notifier().saveProfile(
        name: 'Test User',
        username: 'testuser',
        links: [' twitter.com/me ', '', 'github.com/me'],
      );

      expect(result, EditProfileSaveResult.saved);
      expect(repo.updateSocialLinksArgs?.uid, 'u1');
      expect(repo.updateSocialLinksArgs?.links, [
        'https://twitter.com/me',
        'https://github.com/me',
      ]);
      expect(auth.loadCount, before + 1);
    });

    test('is a no-op when the links are unchanged', () async {
      await signIn(socialLinks: ['https://twitter.com/me']);
      final before = auth.loadCount;

      final result = await notifier().saveProfile(
        name: 'Test User',
        username: 'testuser',
        links: ['twitter.com/me'],
      );

      expect(result, EditProfileSaveResult.noChange);
      expect(repo.updateSocialLinksArgs, isNull);
      expect(auth.loadCount, before);
    });

    test('leaves links alone when none are passed', () async {
      await signIn(socialLinks: ['https://twitter.com/me']);

      await notifier().saveProfile(name: 'New Name', username: 'testuser');

      expect(repo.updateDisplayNameArgs?.name, 'New Name');
      expect(repo.updateSocialLinksArgs, isNull);
    });

    test('can remove every link', () async {
      await signIn(socialLinks: ['https://twitter.com/me']);

      final result = await notifier().saveProfile(
        name: 'Test User',
        username: 'testuser',
        links: [],
      );

      expect(result, EditProfileSaveResult.saved);
      expect(repo.updateSocialLinksArgs?.links, isEmpty);
    });

    test('rethrows a failed save and stops the loading state', () async {
      await signIn();
      repo.updateSocialLinksError = Exception('network down');

      await expectLater(
        notifier().saveProfile(
          name: 'Test User',
          username: 'testuser',
          links: ['github.com/me'],
        ),
        throwsA(isA<Exception>()),
      );

      expect(container.read(editProfileProvider).isLoading, false);
    });
    test(
      'saved links stop counting as unsaved once the user reloads',
      () async {
        await signIn();
        final fields = [' twitter.com/ada ', '', 'github.com/ada'];
        expect(notifier().isLinksChanged(fields), true);

        // What the server returns after the update: the cleaned links.
        auth.state = AuthState.authenticated(
          fakeAuthUser(
            uid: 'u1',
            displayName: 'Test User',
            userName: 'testuser',
          ).copyWith(
            socialLinks: ['https://twitter.com/ada', 'https://github.com/ada'],
          ),
        );

        await notifier().saveProfile(
          name: 'Test User',
          username: 'testuser',
          links: fields,
        );

        expect(notifier().isLinksChanged(fields), false);
      },
    );
  });
}
