import 'package:flutter/material.dart';

import '../controllers/calendar_controller.dart';
import '../models/calendar_event.dart';
import '../models/date_range.dart';
import '../theme/calendar_theme.dart';
import '../utils/date_utils.dart';
import 'day_cell.dart';

/// Displays a single week as a row of [DayCell] widgets.
///
/// Used internally by [JTCalendar] for week view pages.
class JTCalendarWeek extends StatelessWidget {
  /// Creates a week view starting from the week containing [weekStart].
  const JTCalendarWeek({
    required this.weekStart,
    required this.controller,
    required this.theme,
    super.key,
    this.startDate,
    this.endDate,
    this.startOfWeek = 1,
    this.onDateTap,
    this.dayBuilder,
  });

  /// A date in the week to display. The actual start is calculated.
  final DateTime weekStart;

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
    final List<DateTime> dates = JTDateUtils.weekDates(
      weekStart,
      startOfWeek: startOfWeek,
    );

    return Row(
      children: dates.map((DateTime date) {
        return Expanded(child: _buildCell(date));
      }).toList(),
    );
  }

  Widget _buildCell(DateTime date) {
    final bool isSelected = controller.isSelected(date);
    final bool isToday = DayCell.checkIsToday(date);
    final bool isDisabled = _isDisabled(date);
    final bool isInRange = _isInRange(date);
    final List<CalendarEvent> events = controller.eventsFor(date);

    return DayCell(
      date: date,
      isSelected: isSelected,
      isToday: isToday,
      isCurrentMonth: true,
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
