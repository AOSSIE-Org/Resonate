import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resonate/features/auth/model/auth_state.dart';
import 'package:resonate/features/profile/view/pages/delete_account_page.dart';
import 'package:resonate/features/theme/model/theme_list.dart';
import 'package:resonate/features/theme/model/theme_modes.dart';

import '../profile_test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Use the app's font metrics so the label wraps as it does on the device.
  setUpAll(() async {
    final fonts = FontLoader('Poppins');
    for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      fonts.addFont(rootBundle.load('assets/fonts/Poppins-$weight.ttf'));
    }
    await fonts.load();
  });

  const username = 'testuser';
  const scale = 1.5;
  const screen = Size(360, 720);
  final button = find.byType(ElevatedButton);

  Future<void> pumpPage(WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = screen;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    // Build the real button theme after the profile helper initializes UiSizes.
    await pumpProfilePage(
      tester,
      Builder(
        builder: (_) => Theme(
          data: ThemeModes.setLightTheme(ThemeList.getThemeModel('classic')),
          child: const DeleteAccountPage(),
        ),
      ),
      authState: AuthState.authenticated(fakeAuthUser(userName: username)),
    );
  }

  testWidgets(
    'delete button stays reachable with large text and keyboard open',
    (tester) async {
      await pumpPage(tester);
      await tester.showKeyboard(find.byType(TextField));
      const keyboardHeight = 300.0;
      tester.view.viewInsets = const FakeViewPadding(bottom: keyboardHeight);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      expect(button.hitTestable(), findsOneWidget);
      expect(
        tester.getRect(button).bottom,
        lessThanOrEqualTo(screen.height - keyboardHeight),
      );
    },
  );

  testWidgets('confirmation prompt respects large text', (tester) async {
    await pumpPage(tester);
    final prompt = tester.renderObject<RenderParagraph>(
      find.textContaining(username, findRichText: true),
    );
    expect(prompt.textScaler.scale(16), 16 * scale);
  });

  testWidgets('large delete label fits without clipping', (tester) async {
    await pumpPage(tester);
    final label = tester.renderObject<RenderParagraph>(
      find.descendant(of: button, matching: find.byType(RichText)),
    );
    // A fixed height can clip wrapped text without a RenderFlex exception.
    expect(label.didExceedMaxLines, isFalse);
    final requiredHeight = label.getMinIntrinsicHeight(label.size.width);
    expect(label.size.height, greaterThanOrEqualTo(requiredHeight));
  });
}
