import 'dart:math';

import 'package:intl/intl.dart';
import 'package:flutter/widgets.dart';
import '../../../l10n/app_localizations.dart';

extension DateTimeExtensions on DateTime {
  /// Formats a DateTime as a date and time in the device's time zone
  String dateToLocalFormatted() {
    final localDateTime = toLocal();

    final localDate = DateFormat.yMd().format(localDateTime);

    final localTime = DateFormat.jm().format(localDateTime);

    return '$localDate $localTime';
  }

  /// Formats a DateTime to show relative time (e.g., "5 minutes ago")
  ///
  /// Uses the app's localization system to provide translated strings.
  /// Requires a [context] to access localized strings.
  /// Falls back to date format (YYYY-MM-DD) for dates older than 7 days.
  /// Future dates count as "0 minutes ago".
  String formatDateTime(BuildContext context) {
    final now = DateTime.now();
    final difference = now.difference(this);
    final localizations = AppLocalizations.of(context)!;

    if (difference.inMinutes < 60) {
      return localizations.minutesAgo(max(0, difference.inMinutes));
    } else if (difference.inHours < 24) {
      return localizations.hoursAgo(difference.inHours);
    } else if (difference.inDays < 7) {
      return localizations.daysAgo(difference.inDays);
    } else {
      final paddedMonth = month.toString().padLeft(2, '0');
      final paddedDay = day.toString().padLeft(2, '0');
      return '$year-$paddedMonth-$paddedDay';
    }
  }
}
