import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../controllers/calendar_controller.dart';
import '../theme/calendar_theme.dart';

/// Signature for a custom header builder.
typedef HeaderBuilder = Widget Function(
  BuildContext context,
  DateTime currentMonth,
);

/// A navigation header bar for the calendar.
///
/// Shows the current month/year with previous/next navigation arrows.
/// Can be fully replaced via [HeaderBuilder].
class JTCalendarMenu extends StatelessWidget {
  /// Creates a calendar menu/header bar.
  const JTCalendarMenu({
    required this.controller,
    required this.theme,
    super.key,
    this.locale = 'en_US',
    this.headerBuilder,
    this.onPrevious,
    this.onNext,
  });

  /// The calendar controller.
  final CalendarController controller;

  /// Theme for styling.
  final CalendarTheme theme;

  /// Locale for month name formatting.
  final String locale;

  /// Optional custom header builder.
  final HeaderBuilder? headerBuilder;

  /// Called when previous is tapped. Defaults to [controller.goToPrevious].
  final VoidCallback? onPrevious;

  /// Called when next is tapped. Defaults to [controller.goToNext].
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    if (headerBuilder != null) {
      return headerBuilder!(context, controller.focusedDate);
    }

    final CalendarTheme resolved =
        CalendarTheme.fromContext(context).merge(theme);
    final String monthYear =
        DateFormat.yMMMM(locale).format(controller.focusedDate);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: onPrevious ?? controller.goToPrevious,
            tooltip: 'Previous',
          ),
          Text(
            monthYear,
            style: (resolved.headerTextStyle ??
                    const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ))
                .copyWith(color: resolved.headerColor),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: onNext ?? controller.goToNext,
            tooltip: 'Next',
          ),
        ],
      ),
    );
  }
}
