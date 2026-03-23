import 'package:flutter/material.dart';

import '../models/calendar_event.dart';
import '../painters/dot_painter.dart';
import '../theme/calendar_theme.dart';
import '../utils/date_utils.dart';

/// Signature for a custom day cell builder.
///
/// Receives the [context], the [date] to render, whether it [isSelected],
/// and whether it [isToday].
typedef DayBuilder = Widget Function(
  BuildContext context,
  DateTime date,
  bool isSelected,
  bool isToday,
);

/// A single day cell in the calendar grid.
///
/// Displays the day number, selection/today indicators, and event dots.
/// Can be fully replaced via [DayBuilder].
class DayCell extends StatelessWidget {
  /// Creates a day cell for the given [date].
  const DayCell({
    required this.date,
    required this.isSelected,
    required this.isToday,
    required this.isCurrentMonth,
    required this.isDisabled,
    required this.events,
    required this.theme,
    required this.onTap,
    super.key,
    this.isInRange = false,
    this.dayBuilder,
  });

  /// The date this cell represents.
  final DateTime date;

  /// Whether this date is selected.
  final bool isSelected;

  /// Whether this date is today.
  final bool isToday;

  /// Whether this date belongs to the currently displayed month.
  final bool isCurrentMonth;

  /// Whether this date is outside the allowed range.
  final bool isDisabled;

  /// Whether this date is within a selected range.
  final bool isInRange;

  /// Events for this date.
  final List<CalendarEvent> events;

  /// Theme for styling.
  final CalendarTheme theme;

  /// Called when the cell is tapped.
  final VoidCallback? onTap;

  /// Optional custom builder. If provided, replaces the default rendering.
  final DayBuilder? dayBuilder;

  @override
  Widget build(BuildContext context) {
    if (dayBuilder != null) {
      return GestureDetector(
        onTap: isDisabled ? null : onTap,
        child: dayBuilder!(context, date, isSelected, isToday),
      );
    }

    return GestureDetector(
      onTap: isDisabled ? null : onTap,
      child: Padding(
        padding: theme.cellPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _buildDayNumber(context),
            const SizedBox(height: 2),
            DotIndicator(events: events, theme: theme),
          ],
        ),
      ),
    );
  }

  Widget _buildDayNumber(BuildContext context) {
    final CalendarTheme resolved = _resolveTheme(context);
    final Color textColor = _textColor(resolved);

    Widget child = Text(
      '${date.day}',
      style: (resolved.dayTextStyle ?? const TextStyle()).copyWith(
        color: textColor,
        fontWeight: isToday || isSelected ? FontWeight.bold : null,
      ),
    );

    if (isSelected) {
      child = _wrapWithDecoration(
        child: child,
        color: resolved.selectedColor ?? Colors.blue,
        shape: resolved.selectedShape,
      );
    } else if (isToday) {
      child = _wrapWithDecoration(
        child: child,
        color: Colors.transparent,
        shape: resolved.todayShape,
        border:
            Border.all(color: resolved.todayColor ?? Colors.red, width: 1.5),
      );
    } else if (isInRange) {
      child = _wrapWithDecoration(
        child: child,
        color: resolved.rangeColor ?? Colors.blue.withAlpha(51),
        shape: BoxShape.rectangle,
      );
    }

    return child;
  }

  Color _textColor(CalendarTheme resolved) {
    if (isDisabled) return resolved.disabledColor ?? Colors.grey;
    if (isSelected) return resolved.selectedTextColor ?? Colors.white;
    if (isToday) return resolved.todayTextColor ?? Colors.red;
    if (!isCurrentMonth) return resolved.outsideMonthColor ?? Colors.grey;

    final bool isWeekend =
        date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
    if (isWeekend) return resolved.weekendColor ?? Colors.grey;

    return resolved.weekdayColor ?? Colors.black;
  }

  CalendarTheme _resolveTheme(BuildContext context) {
    return CalendarTheme.fromContext(context).merge(theme);
  }

  Widget _wrapWithDecoration({
    required Widget child,
    required Color color,
    required BoxShape shape,
    BoxBorder? border,
  }) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: shape,
        border: border,
      ),
      child: child,
    );
  }

  /// Returns `true` if the given [date] is today.
  static bool checkIsToday(DateTime date) {
    return JTDateUtils.isSameDay(date, DateTime.now());
  }
}
