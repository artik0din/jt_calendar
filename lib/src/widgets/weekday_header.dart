import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../theme/calendar_theme.dart';

/// Displays a row of weekday names (Mon, Tue, … or localized equivalents).
///
/// The [startOfWeek] controls which day appears first (1 = Monday, 7 = Sunday).
class WeekdayHeader extends StatelessWidget {
  /// Creates a weekday header row.
  const WeekdayHeader({
    required this.theme,
    super.key,
    this.locale = 'en_US',
    this.startOfWeek = 1,
  });

  /// The calendar theme for styling.
  final CalendarTheme theme;

  /// The locale for weekday name formatting.
  final String locale;

  /// The first day of the week (1 = Monday, 7 = Sunday).
  final int startOfWeek;

  @override
  Widget build(BuildContext context) {
    final CalendarTheme resolved =
        CalendarTheme.fromContext(context).merge(theme);
    final DateFormat formatter = DateFormat.E(locale);

    // Generate weekday names starting from startOfWeek
    // DateTime(2024, 1, 1) is a Monday
    final List<String> names = List<String>.generate(7, (int i) {
      final int day = ((startOfWeek - 1 + i) % 7);
      // Use a known Monday (Jan 1, 2024) as reference
      final DateTime ref = DateTime(2024, 1, 1 + day);
      return formatter.format(ref);
    });

    return Row(
      children: names.map((String name) {
        return Expanded(
          child: Center(
            child: Text(
              name,
              style:
                  (resolved.weekdayTextStyle ?? const TextStyle(fontSize: 12))
                      .copyWith(
                color: resolved.weekdayColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
