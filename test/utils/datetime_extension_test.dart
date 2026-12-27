import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resonate/l10n/app_localizations.dart';
import 'package:resonate/utils/extensions/datetime_extension.dart';

void main() {
  group('dateToLocalFormatted', () {
    // intl separates the time from AM/PM with a narrow no-break space.
    const nnbsp = '\u202F';

    test('joins the date and a 12-hour time', () {
      expect(
        DateTime(2026, 1, 5, 9, 7).dateToLocalFormatted(),
        '1/5/2026 9:07${nnbsp}AM',
      );
      expect(
        DateTime(2026, 11, 23, 15, 45).dateToLocalFormatted(),
        '11/23/2026 3:45${nnbsp}PM',
      );
    });

    test('shows midnight and noon as 12, not 0', () {
      expect(
        DateTime(2026, 1, 5).dateToLocalFormatted(),
        '1/5/2026 12:00${nnbsp}AM',
      );
      expect(
        DateTime(2026, 1, 5, 12).dateToLocalFormatted(),
        '1/5/2026 12:00${nnbsp}PM',
      );
    });

    test('converts a UTC value to local time first', () {
      final local = DateTime(2026, 1, 5, 9, 7);

      expect(local.toUtc().dateToLocalFormatted(), '1/5/2026 9:07${nnbsp}AM');
    });
  });

  group('formatDateTime', () {
    Future<BuildContext> pumpContext(
      WidgetTester tester, {
      Locale locale = const Locale('en'),
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SizedBox(),
        ),
      );
      await tester.pumpAndSettle();
      return tester.element(find.byType(SizedBox).last);
    }

    // formatDateTime reads the clock itself, so values just below a threshold
    // leave a margin for the time that passes before it does.
    const cases = <(String, Duration, String)>[
      ('0 minutes', Duration.zero, '0 minutes ago'),
      ('1 minute', Duration(minutes: 1), '1 minute ago'),
      ('5 minutes', Duration(minutes: 5), '5 minutes ago'),
      (
        'just under an hour',
        Duration(minutes: 59, seconds: 30),
        '59 minutes ago',
      ),
      ('60 minutes', Duration(minutes: 60), '1 hour ago'),
      ('3 hours', Duration(hours: 3), '3 hours ago'),
      ('just under a day', Duration(hours: 23, minutes: 59), '23 hours ago'),
      ('24 hours', Duration(hours: 24), '1 day ago'),
      ('just under a week', Duration(days: 6, hours: 23), '6 days ago'),
    ];

    for (final (name, age, expected) in cases) {
      testWidgets('$name old reads "$expected"', (tester) async {
        final context = await pumpContext(tester);

        expect(DateTime.now().subtract(age).formatDateTime(context), expected);
      });
    }

    testWidgets('switches to the calendar date at 7 days', (tester) async {
      final context = await pumpContext(tester);
      final weekAgo = DateTime.now().subtract(const Duration(days: 7));

      expect(weekAgo.formatDateTime(context), isNot(contains('ago')));
      expect(weekAgo.formatDateTime(context), startsWith('${weekAgo.year}-'));
    });

    testWidgets('shows older values as YYYY-MM-DD', (tester) async {
      final context = await pumpContext(tester);

      expect(DateTime(2020, 11, 23).formatDateTime(context), '2020-11-23');
    });

    testWidgets('zero-pads single-digit months and days', (tester) async {
      final context = await pumpContext(tester);

      expect(DateTime(2020, 1, 5).formatDateTime(context), '2020-01-05');
      expect(DateTime(2020, 1, 15).formatDateTime(context), '2020-01-15');
      expect(DateTime(2020, 12, 5).formatDateTime(context), '2020-12-05');
    });

    for (final (name, ahead) in const [
      ('5 minutes', Duration(minutes: 5)),
      ('3 hours', Duration(hours: 3)),
      ('30 days', Duration(days: 30)),
    ]) {
      testWidgets('$name in the future reads "0 minutes ago"', (tester) async {
        final context = await pumpContext(tester);

        expect(
          DateTime.now().add(ahead).formatDateTime(context),
          '0 minutes ago',
        );
      });
    }

    testWidgets('uses the locale of the given context', (tester) async {
      final context = await pumpContext(tester, locale: const Locale('hi'));
      final hindi = await AppLocalizations.delegate.load(const Locale('hi'));
      final value = DateTime.now().subtract(const Duration(minutes: 5));

      expect(value.formatDateTime(context), hindi.minutesAgo(5));
      expect(value.formatDateTime(context), isNot('5 minutes ago'));
    });
  });
}
