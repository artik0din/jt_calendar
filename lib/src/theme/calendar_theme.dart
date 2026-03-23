import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Theme configuration for [JTCalendar].
///
/// Controls colors, text styles, and shapes used throughout the calendar.
/// When a property is null, sensible defaults derived from the app's
/// [ThemeData] are used.
///
/// ```dart
/// CalendarTheme(
///   selectedColor: Colors.blue,
///   todayColor: Colors.red,
///   dotColor: Colors.green,
/// )
/// ```
class CalendarTheme extends Equatable {
  /// Creates a calendar theme with the given customizations.
  const CalendarTheme({
    this.selectedColor,
    this.todayColor,
    this.dotColor,
    this.weekdayColor,
    this.weekendColor,
    this.outsideMonthColor,
    this.disabledColor,
    this.headerColor,
    this.backgroundColor,
    this.selectedTextColor,
    this.todayTextColor,
    this.selectedShape = BoxShape.circle,
    this.todayShape = BoxShape.circle,
    this.dayTextStyle,
    this.weekdayTextStyle,
    this.headerTextStyle,
    this.dotSize = 6.0,
    this.cellPadding = const EdgeInsets.all(2.0),
    this.rangeColor,
  });

  /// Background color for the selected date indicator.
  final Color? selectedColor;

  /// Border/indicator color for today's date.
  final Color? todayColor;

  /// Default color for event dot markers.
  final Color? dotColor;

  /// Text color for weekday names (Mon-Fri).
  final Color? weekdayColor;

  /// Text color for weekend day names (Sat-Sun).
  final Color? weekendColor;

  /// Text color for dates outside the current month.
  final Color? outsideMonthColor;

  /// Text color for disabled (out-of-range) dates.
  final Color? disabledColor;

  /// Color for the header/month navigation bar.
  final Color? headerColor;

  /// Background color for the entire calendar.
  final Color? backgroundColor;

  /// Text color for selected dates.
  final Color? selectedTextColor;

  /// Text color for today's date.
  final Color? todayTextColor;

  /// Shape of the selected date indicator.
  final BoxShape selectedShape;

  /// Shape of today's date indicator.
  final BoxShape todayShape;

  /// Text style for day numbers.
  final TextStyle? dayTextStyle;

  /// Text style for weekday header labels.
  final TextStyle? weekdayTextStyle;

  /// Text style for the month/year header.
  final TextStyle? headerTextStyle;

  /// Diameter of event dot indicators in logical pixels.
  final double dotSize;

  /// Padding around each day cell.
  final EdgeInsets cellPadding;

  /// Background color for date range selection.
  final Color? rangeColor;

  /// Returns a new [CalendarTheme] with values from [other] replacing nulls.
  CalendarTheme merge(CalendarTheme? other) {
    if (other == null) return this;
    return CalendarTheme(
      selectedColor: selectedColor ?? other.selectedColor,
      todayColor: todayColor ?? other.todayColor,
      dotColor: dotColor ?? other.dotColor,
      weekdayColor: weekdayColor ?? other.weekdayColor,
      weekendColor: weekendColor ?? other.weekendColor,
      outsideMonthColor: outsideMonthColor ?? other.outsideMonthColor,
      disabledColor: disabledColor ?? other.disabledColor,
      headerColor: headerColor ?? other.headerColor,
      backgroundColor: backgroundColor ?? other.backgroundColor,
      selectedTextColor: selectedTextColor ?? other.selectedTextColor,
      todayTextColor: todayTextColor ?? other.todayTextColor,
      selectedShape: selectedShape,
      todayShape: todayShape,
      dayTextStyle: dayTextStyle ?? other.dayTextStyle,
      weekdayTextStyle: weekdayTextStyle ?? other.weekdayTextStyle,
      headerTextStyle: headerTextStyle ?? other.headerTextStyle,
      dotSize: dotSize,
      cellPadding: cellPadding,
      rangeColor: rangeColor ?? other.rangeColor,
    );
  }

  /// Creates a default theme based on the given [context]'s theme data.
  static CalendarTheme fromContext(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    return CalendarTheme(
      selectedColor: theme.colorScheme.primary,
      todayColor: theme.colorScheme.secondary,
      dotColor: theme.colorScheme.primary,
      weekdayColor: theme.textTheme.bodyMedium?.color,
      weekendColor: isDark ? Colors.grey[400] : Colors.grey[600],
      outsideMonthColor: isDark ? Colors.grey[700] : Colors.grey[400],
      disabledColor: isDark ? Colors.grey[800] : Colors.grey[300],
      headerColor: theme.textTheme.titleLarge?.color,
      backgroundColor: theme.scaffoldBackgroundColor,
      selectedTextColor: theme.colorScheme.onPrimary,
      todayTextColor: theme.colorScheme.secondary,
      rangeColor: theme.colorScheme.primary.withAlpha(51),
    );
  }

  @override
  List<Object?> get props => [
        selectedColor,
        todayColor,
        dotColor,
        weekdayColor,
        weekendColor,
        outsideMonthColor,
        disabledColor,
        headerColor,
        backgroundColor,
        selectedTextColor,
        todayTextColor,
        selectedShape,
        todayShape,
        dayTextStyle,
        weekdayTextStyle,
        headerTextStyle,
        dotSize,
        cellPadding,
        rangeColor,
      ];
}
