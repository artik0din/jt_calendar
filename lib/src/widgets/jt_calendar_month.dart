import 'package:flutter/material.dart';

import '../controllers/calendar_controller.dart';
import '../models/calendar_event.dart';
import '../models/date_range.dart';
import '../theme/calendar_theme.dart';
import '../utils/date_utils.dart';
import 'day_cell.dart';

/// Displays a single month as a grid of [DayCell] widgets.
///
/// This is used internally by [JTCalendar] for month view pages.
class JTCalendarMonth extends StatelessWidget {
  /// Creates a month view for the given [year] and [month].
  const JTCalendarMonth({
    required this.year,
    required this.month,
    required this.controller,
    required this.theme,
    super.key,
    this.startDate,
    this.endDate,
    this.startOfWeek = 1,
    this.onDateTap,
    this.dayBuilder,
  });

  /// The year to display.
  final int year;

  /// The month to display (1-12).
  final int month;

  /// The calendar controller for state.
  final CalendarController controller;

  /// Theme for styling.
  final CalendarTheme theme;

  /// Optional earliest selectable date.
  final DateTime? startDate;

  /// Optional latest selectable date.
  final DateTime? endDate;

  /// First day of the week (1 = Monday, 7 = Sunday).
  final int startOfWeek;

  /// Called when a date is tapped.
  final ValueChanged<DateTime>? onDateTap;

  /// Optional custom day cell builder.
  final DayBuilder? dayBuilder;

  @override
  Widget build(BuildContext context) {
    final List<DateTime> dates = JTDateUtils.monthGridDates(
      year,
      month,
      startOfWeek: startOfWeek,
    );

    final int rowCount = dates.length ~/ 7;

    return Column(
      children: List<Widget>.generate(rowCount, (int row) {
        return Expanded(
          child: Row(
            children: List<Widget>.generate(7, (int col) {
              final DateTime date = dates[row * 7 + col];
              return Expanded(child: _buildCell(date));
            }),
          ),
        );
      }),
    );
  }

  Widget _buildCell(DateTime date) {
    final bool isCurrentMonth = date.month == month && date.year == year;
    final bool isSelected = controller.isSelected(date);
    final bool isToday = DayCell.checkIsToday(date);
    final bool isDisabled = _isDisabled(date);
    final bool isInRange = _isInRange(date);
    final List<CalendarEvent> events = controller.eventsFor(date);

    return DayCell(
      date: date,
      isSelected: isSelected,
      isToday: isToday,
      isCurrentMonth: isCurrentMonth,
      isDisabled: isDisabled,
      isInRange: isInRange,
      events: events,
      theme: theme,
      dayBuilder: dayBuilder,
      onTap: () => _onTap(date),
    );
  }

  bool _isDisabled(DateTime date) {
    if (startDate != null &&
        date.isBefore(JTDateUtils.normalizeDate(startDate!))) {
      return true;
    }
    if (endDate != null && date.isAfter(JTDateUtils.normalizeDate(endDate!))) {
      return true;
    }
    return false;
  }

  bool _isInRange(DateTime date) {
    final JTDateRange? range = controller.selectedRange;
    if (range == null) return false;
    return range.contains(date);
  }

  void _onTap(DateTime date) {
    controller.selectDate(date);
    onDateTap?.call(date);
  }
}
